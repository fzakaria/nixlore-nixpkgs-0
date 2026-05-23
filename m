From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulumi: 3.192.0 -> 3.234.0
Date: Sat, 23 May 2026 14:25:38 +0000
Message-ID: <516851.rc3292917319@nixpkgs.nixlore.dev>
In-Reply-To: <516851.patch.77a01c11c378@nixpkgs.nixlore.dev>
References: <516851@nixpkgs.nixlore.dev> <516851.patch.77a01c11c378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516851#discussion_r3292917319
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix b/pkgs/by-name/pu/pulumi/plugins/pulumi-bun/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://www.pulumi.com/docs/iac/languages-sdks/javascript/";
> +    description = "Language host for Pulumi programs written in TypeScript & JavaScript (Bun)";
> +    license = lib.licenses.asl20;
> +    mainProgram = "pulumi-language-bun";
> +    maintainers = with lib.maintainers; [
> +      tie

Not sure why you're adding someone else as the maintainer for the new package
