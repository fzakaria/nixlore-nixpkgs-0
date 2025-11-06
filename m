From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Thu, 06 Nov 2025 20:04:23 +0000
Message-ID: <459230.rc2500644113@nixpkgs.nixlore.dev>
In-Reply-To: <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2500644113
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Database management made easy";
> +    homepage = "https://tableplus.com";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ rhydianjenkins ];

adding a maintainer entry and splitting the package should be separate from each other
