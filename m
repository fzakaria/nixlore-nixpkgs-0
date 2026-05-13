From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Wed, 13 May 2026 20:59:49 +0000
Message-ID: <519226.rc3237416751@nixpkgs.nixlore.dev>
In-Reply-To: <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.patch.9812036e856e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3237416751
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  yarn-berry_4,
> +  nodejs_24,
> +  electron_39,

Does losslesscut only builds or runs on these versions of dependencies?
