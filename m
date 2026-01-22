From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cagent: init at 1.19.0
Date: Thu, 22 Jan 2026 11:39:26 +0000
Message-ID: <479102.rc2716544029@nixpkgs.nixlore.dev>
In-Reply-To: <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
References: <479102@nixpkgs.nixlore.dev> <479102.patch.a2e247703853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479102#discussion_r2716544029
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cagent/package.nix b/pkgs/by-name/ca/cagent/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    longDescription = ''
> +      A powerful, easy-to-use, customizable multi-agent runtime that
> +      orchestrates AI agents with specialized capabilities and tools,
> +      and the interactions between agents.
> +    '';
> +    homepage = "https://github.com/docker/cagent";
> +    changelog = "${finalAttrs.meta.downloadPage}/tag/v${finalAttrs.version}";
> +    downloadPage = "${finalAttrs.meta.homepage}/releases";

Slightly similarly here - I think it'd be a bit more correct to decouple this attributes.
