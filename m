From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rapidraw: Camera Tethering Support
Date: Thu, 03 Sep 2026 16:47:13 +0000
Message-ID: <559584.c5529036238@nixpkgs.nixlore.dev>
In-Reply-To: <559584@nixpkgs.nixlore.dev>
References: <559584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559584#issuecomment-5529036238
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work already in the version that's on NixOS unstable (see #555399). When I tested it, it seemed to all work fine. Is it not working for you?

Note that we can't bring this to NixOS 26.05, due to a newer Rust version being required.
