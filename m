From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-rs: 0.3.1 -> 0.3.2
Date: Thu, 29 Oct 2026 08:16:28 +0000
Message-ID: <578782.c6491560812@nixpkgs.nixlore.dev>
In-Reply-To: <578782@nixpkgs.nixlore.dev>
References: <578782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578782#issuecomment-6491560812
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient, would you have time to review this? `tuxedo-drivers` currently fails to build (for every kernel on nixos-unstable, and for `linuxPackages_latest` on 26.05, see #576266), and the fix for that in #577948 is waiting for this PR, because without it the CPU on the InfinityBook Pro AMD Gen9 and Gen10 gets throttled under load (see PR description).
