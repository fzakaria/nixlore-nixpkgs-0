From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microkit-sdk: init at 2.3.1
Date: Fri, 16 Oct 2026 14:52:40 +0000
Message-ID: <572133.rc4295969091@nixpkgs.nixlore.dev>
In-Reply-To: <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
References: <572133@nixpkgs.nixlore.dev> <572133.patch.acfa8d94bc2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572133#discussion_r4295969091
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/microkit-sdk/package.nix b/pkgs/by-name/mi/microkit-sdk/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +
> +  passthru = { inherit sel4Src; };
> +
> +  meta = {
> +    description = "SDK for building systems on the seL4 Microkit";
> +    homepage = "https://docs.sel4.systems/projects/microkit/";
> +    changelog = "https://docs.sel4.systems/releases/microkit/${finalAttrs.version}";
> +    maintainers = [ lib.maintainers.r4v3n6101 ];

You may add me, if you like
