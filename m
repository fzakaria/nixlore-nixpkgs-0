From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableplus: add linux support
Date: Tue, 30 Dec 2025 12:01:03 +0000
Message-ID: <459230.rc2652860877@nixpkgs.nixlore.dev>
In-Reply-To: <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
References: <459230@nixpkgs.nixlore.dev> <459230.patch.1bac715b6c3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459230#discussion_r2652860877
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

See https://github.com/NixOS/nixpkgs/blob/18b698b6564e86fa05be8668f43a7ca28ee076c4/pkgs/README.md#meta-attributes
```suggestion
    maintainers = with lib.maintainers; [ rhydianjenkins ];
    mainProgram = "tableplus";
```
