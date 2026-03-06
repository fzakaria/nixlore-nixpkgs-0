From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gws: init at 0.6.3
Date: Fri, 06 Mar 2026 15:15:00 +0000
Message-ID: <496806.rc2896329782@nixpkgs.nixlore.dev>
In-Reply-To: <496806.patch.055bb318b1fe@nixpkgs.nixlore.dev>
References: <496806@nixpkgs.nixlore.dev> <496806.patch.055bb318b1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496806#discussion_r2896329782
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gws/package.nix b/pkgs/by-name/gw/gws/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = {
> +    description = "One CLI for all of Google Workspace";
> +    homepage = "https://github.com/googleworkspace/cli";
> +    changelog = "https://github.com/googleworkspace/cli/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    mainProgram = "gws";
> +    maintainers = [ ];

I cannot merge this package without you as a maintainer in here 😅
