From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Sat, 07 Mar 2026 23:43:42 +0000
Message-ID: <489310.rc2900833779@nixpkgs.nixlore.dev>
In-Reply-To: <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev> <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#discussion_r2900833779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix b/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    description = "CloudFormation Language Server";
> +    mainProgram = "cfn-lsp-server";
> +    homepage = "https://github.com/aws-cloudformation/cloudformation-languageserver";
> +    license = lib.licenses.asl20;
> +    platforms = lib.filter (k: k != "version") (builtins.attrNames sources);
> +    maintainers = with lib.maintainers; [

We probably should also set sourceProvenance
