From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: restart hourly with a timer instead of RuntimeMaxSec
Date: Sat, 03 Oct 2026 11:49:24 +0000
Message-ID: <569001.c5968872142@nixpkgs.nixlore.dev>
In-Reply-To: <569001@nixpkgs.nixlore.dev>
References: <569001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569001#issuecomment-5968872142
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! If it turns out the restart isn't needed anymore, I'll open a follow-up PR to drop it, or to make it opt-in by defaulting `restartInterval` to `null`, whichever you prefer.

Disclosure: drafted with help from Claude Code (Claude Opus 5.5).
