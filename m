From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Sat, 06 Jun 2026 04:46:33 +0000
Message-ID: <517991.rc3366658446@nixpkgs.nixlore.dev>
In-Reply-To: <517991.rc3301774815@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev> <517991.rc3301774815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#discussion_r3366658446
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tzpfms.nix b/nixos/modules/system/boot/tzpfms.nix
> @@ -0,0 +1,253 @@
> [...]
> +    ]) cfg.backends
> +  );
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ toastal ];
> +
> +  options = {
> +    boot.initrd.tzpfms = {

@toastal ^
