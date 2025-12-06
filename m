From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: don't touch dontFixup on darwin if it's false
Date: Sat, 06 Dec 2025 03:42:04 +0000
Message-ID: <468288.c3619417067@nixpkgs.nixlore.dev>
In-Reply-To: <468288@nixpkgs.nixlore.dev>
References: <468288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468288#issuecomment-3619417067
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To validate the fix, build `firefox` on darwin and confirm that it does NOT attempt to build `firefox-unwrapped` (instead pulling the cached version).
