From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 22:53:01 +0000
Message-ID: <444178.rc2364748049@nixpkgs.nixlore.dev>
In-Reply-To: <444178.rc2363493205@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev> <444178.rc2363493205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178#discussion_r2364748049
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "-X=github.com/alvinunreal/tmuxai/internal.Date=1970-01-01T00:00:00Z"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "AI-Powered, Non-Intrusive Terminal Assistant";
> +    homepage = "https://github.com/alvinunreal/tmuxai";

Actually, my comment was wrong...
