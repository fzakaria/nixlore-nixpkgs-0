From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 22:33:07 +0000
Message-ID: <459230.rc2654063966@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2652860877@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2652860877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2654063966
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Database management made easy";
> +    homepage = "https://tableplus.com";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ rhydianjenkins ];

Good catch!
