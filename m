From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 01:35:18 +0000
Message-ID: <519226.rc3238507144@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3237416751@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3237416751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3238507144
X-GitHub-Login: shelvacu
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

yarn-berry_4: yes, only works with v4
nodejs_24: I don't know, but the nixpkgs manual recommends pinning to a specific version. 24 is the latest LTS
electron_39: I wanted to do v38 to match [upstream](https://github.com/mifi/lossless-cut/blob/260510615e865ff97ea23b27d9184cb3af3d5c13/yarn.lock#L6181) but v39 is the closest supported in nixpkgs
