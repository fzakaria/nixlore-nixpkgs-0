From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmify: init at 0.4.20
Date: Fri, 29 May 2026 11:31:25 +0000
Message-ID: <525507.rc3324023142@nixpkgs.nixlore.dev>
In-Reply-To: <525507.rc3323768081@nixpkgs.nixlore.dev>
References: <525507@nixpkgs.nixlore.dev> <525507.rc3323768081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525507#discussion_r3324023142
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helmify/package.nix b/pkgs/by-name/he/helmify/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = {
> +    description = "Creates Helm chart from Kubernetes yaml";
> +    homepage = "https://github.com/arttor/helmify";
> +    changelog = "https://github.com/arttor/helmify/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ jlesquembre ];
> +    mainProgram = "helmify";

Yeah, most don't have. I don't know why. I think putting all platforms would be hurtful
