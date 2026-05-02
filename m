From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] comfyui: init at 0.29.0; nixos/comfyui: init
Date: Sat, 02 May 2026 17:39:05 +0000
Message-ID: <515744.rc3176988866@nixpkgs.nixlore.dev>
In-Reply-To: <515744.patch.a749274af00e@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev> <515744.patch.a749274af00e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744#discussion_r3176988866
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix

Do you mind adding `doCheck = false` with an explanation on why the tests are not enabled ? For each new packages.
