From: "RhydianJenkins" <RhydianJenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Thu, 06 Nov 2025 20:19:01 +0000
Message-ID: <459230.rc2500699289@nixpkgs.nixlore.dev>
In-Reply-To: <459230.rc2500644113@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.rc2500644113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2500699289
X-GitHub-Login: RhydianJenkins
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

Righto!

I've separated it into two commits.
