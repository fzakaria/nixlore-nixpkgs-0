From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/rke2: merge code with nixos/k3s
Date: Thu, 02 Oct 2025 08:30:47 +0000
Message-ID: <447847.rc2397727039@nixpkgs.nixlore.dev>
In-Reply-To: <447847.patch.5c23a1c351a3@nixpkgs.nixlore.dev>
References: <447847@nixpkgs.nixlore.dev> <447847.patch.5c23a1c351a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447847#discussion_r2397727039
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -157,6 +157,7 @@ buildGoModule (finalAttrs: {
>      changelog = "https://github.com/rancher/rke2/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
> +      azey7f

I think this should be in a dedicated commit: "rke2: add azey7f as maintainer"
