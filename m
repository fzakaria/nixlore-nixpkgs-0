From: "moeleak" <moeleak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio: support aarch64-darwin
Date: Fri, 04 Dec 2026 15:03:58 +0000
Message-ID: <591713.rc4801536751@nixpkgs.nixlore.dev>
In-Reply-To: <591713.rc4800992147@nixpkgs.nixlore.dev>
References: <591713@nixpkgs.nixlore.dev> <591713.rc4800992147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591713#discussion_r4801536751
X-GitHub-Login: moeleak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix

Thanks for testing it! Yes, I will try to maintain it. I've added myself to the maintainers.

A separate package would have to copy or override this derivation and would break the same way when OBS changes its CMake. It only moves where the breakage shows up. As a maintainer I'm requested for review on OBS updates, so I can build them on darwin with nixpkgs-review before they're merged.
