From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Thu, 28 May 2026 00:28:07 +0000
Message-ID: <523139.rc3314635618@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3313868510@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3313868510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3314635618
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix

The one in `nixos-unstable`, 3.8.0. I ran `sudo nix-collect-garbage -d` and ran nixpkgs-review again and this time `folly.passthru.tests.django` failed without even producing a log? But then I built it manually with `nix build .#folly.passthru.tests.django` and then it worked? 🤔
