From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apfel-llm: init at 1.0.5
Date: Wed, 22 Apr 2026 10:07:29 +0000
Message-ID: <508084.rc3123156691@nixpkgs.nixlore.dev>
In-Reply-To: <508084.rc3122189617@nixpkgs.nixlore.dev>
References: <508084@nixpkgs.nixlore.dev> <508084.rc3122189617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508084#discussion_r3123156691
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apfel-llm/package.nix b/pkgs/by-name/ap/apfel-llm/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Local Apple Intelligence LLM CLI and server";
> +    homepage = "https://github.com/Arthur-Ficial/apfel";
> +    changelog = "https://github.com/Arthur-Ficial/apfel/releases/tag/${finalAttrs.src.tag}";

Makes sense! Thanks!
