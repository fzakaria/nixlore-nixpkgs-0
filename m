From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox, thunderbird: enable LTO on Darwin
Date: Wed, 14 Jan 2026 01:33:14 +0000
Message-ID: <457369.c3747290020@nixpkgs.nixlore.dev>
In-Reply-To: <457369@nixpkgs.nixlore.dev>
References: <457369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457369#issuecomment-3747290020
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt My thinking is that since we have the flag, and two main platforms now use LTO by default, the codepath for non-LTO may become abandoned and break. Adding test cases to build non-LTO was my attempt to address this concern of mine. Let me know if you think it's not a valid concern.
