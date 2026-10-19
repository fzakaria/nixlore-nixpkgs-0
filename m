From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wannier90: 3.1.0 -> 4.0.3 and quantum-espresso: 7.5 -> 7.6
Date: Mon, 19 Oct 2026 14:24:23 +0000
Message-ID: <576015.rc4314975339@nixpkgs.nixlore.dev>
In-Reply-To: <576015.patch.a644de319f61@nixpkgs.nixlore.dev>
References: <576015@nixpkgs.nixlore.dev> <576015.patch.a644de319f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576015#discussion_r4314975339
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wannier90/package.nix b/pkgs/by-name/wa/wannier90/package.nix

Please use `lib.strings.cmakeBool` to generate these
