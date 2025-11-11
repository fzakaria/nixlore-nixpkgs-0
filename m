From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cooklang-chef: init at version 0.10.2
Date: Tue, 11 Nov 2025 20:36:51 +0000
Message-ID: <460760.rc2515709235@nixpkgs.nixlore.dev>
In-Reply-To: <460760.patch.42125cb264e2@nixpkgs.nixlore.dev>
References: <460760@nixpkgs.nixlore.dev> <460760.patch.42125cb264e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460760#discussion_r2515709235
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cooklang-chef/package.nix b/pkgs/by-name/co/cooklang-chef/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    homepage = "https://github.com/Zheoni/cooklang-chef";
> +    description = "A CLI to manage cooklang recipes with extensions";
> +    changelog = "https://github.com/Zheoni/cooklang-chef/releases/tag/v${version}";
> +    license = licenses.mit;
> +    mainProgram = "chef";
> +    maintainers = [ maintainers.mathematicaster ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +  };

Per https://github.com/NixOS/nixpkgs/issues/208242 we should remove `with lib;` from `meta` and be explicit.
