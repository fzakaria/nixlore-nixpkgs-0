From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: doesn't start after updating to `26.11.20261001`
Date: Sat, 24 Oct 2026 10:50:50 +0000
Message-ID: <575803.c6383309786@nixpkgs.nixlore.dev>
In-Reply-To: <575803@nixpkgs.nixlore.dev>
References: <575803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575803#issuecomment-6383309786
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this very much sounds like version mismatches what `/run/opengl-driver/lib` provides and whats mixed in from dependencies pulled in by the upstream niri. (one of the few cases where dynamic loading still happens and comes to bite us)
