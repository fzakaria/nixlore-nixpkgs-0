From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmify: init at 0.4.20
Date: Fri, 29 May 2026 11:17:17 +0000
Message-ID: <525507.rc3323950574@nixpkgs.nixlore.dev>
In-Reply-To: <525507.rc3323768081@nixpkgs.nixlore.dev>
References: <525507@nixpkgs.nixlore.dev> <525507.rc3323768081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525507#discussion_r3323950574
X-GitHub-Login: jlesquembre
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

Not sure about it, I don't see other Go packages having a platform (unless they are limited to a specific platform). Maybe I could add all platforms?
