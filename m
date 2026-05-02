From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfk: init at 0.9.36
Date: Sat, 02 May 2026 12:02:00 +0000
Message-ID: <515734.rc3176589941@nixpkgs.nixlore.dev>
In-Reply-To: <515734.patch.f49203b1e534@nixpkgs.nixlore.dev>
References: <515734@nixpkgs.nixlore.dev> <515734.patch.f49203b1e534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515734#discussion_r3176589941
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lf/lfk/package.nix b/pkgs/by-name/lf/lfk/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-2YhpOg5asUYaMQxorwTt1gkyiA165wjBxDoIUJ74sro=";
> +
> +  ldflags = [ "-s" ];
> +
> +  meta = {
> +    description = "LFK is a lightning-fast, keyboard-focused, yazi-inspired terminal user interface for navigating and managing Kubernetes clusters. Built for speed and efficiency, it brings a three-column Miller columns layout with an owner-based resource hierarchy to your terminal";

I think the description is too long. It looks like this belongs in the `longDescription`.
