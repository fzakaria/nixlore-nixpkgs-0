From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feat: add module option `extraFsOptions` to `.amazonImage` for use with `make-disk-image`
Date: Tue, 11 Nov 2025 22:51:06 +0000
Message-ID: <458868.rc2516070897@nixpkgs.nixlore.dev>
In-Reply-To: <458868.rc2509408502@nixpkgs.nixlore.dev>
References: <458868@nixpkgs.nixlore.dev> <458868.rc2509408502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458868#discussion_r2516070897
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -150,6 +150,9 @@
>    # The root file system type.
>    fsType ? "ext4",
>  
> +  # i.e. -i 256 for ext4
> +  extraFsOptions ? "",

Addressed in b3841eca220d063d565ee6aa042abbc4ce972f89
