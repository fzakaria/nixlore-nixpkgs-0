From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completor: init at 0.2.0
Date: Sat, 17 Oct 2026 00:22:36 +0000
Message-ID: <568244.rc4300463575@nixpkgs.nixlore.dev>
In-Reply-To: <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
References: <568244@nixpkgs.nixlore.dev> <568244.patch.52c084fbbd62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568244#discussion_r4300463575
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-completor/package.nix b/pkgs/by-name/ba/bash-completor/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Create bash completion scripts in a declarative way";
> +    homepage = "https://github.com/adoyle-h/bash-completor";
> +    changelog = "https://github.com/adoyle-h/bash-completor/blob/v${finalAttrs.version}/CHANGELOG.md#v${finalAttrs.version}";
> +    mainProgram = "bash-completor";
> +    license = with lib.licenses; [

(No action required) We could use compound license (with AND) here, see https://github.com/NixOS/nixpkgs/pull/568049 that is the direction nixpkgs is moving at for license metadata.
