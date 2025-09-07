From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krename: re-init at 5.0.60
Date: Sun, 07 Sep 2025 14:22:01 +0000
Message-ID: <440935.rc2328705587@nixpkgs.nixlore.dev>
In-Reply-To: <440935.patch.6fb4f94696df@nixpkgs.nixlore.dev>
References: <440935@nixpkgs.nixlore.dev> <440935.patch.6fb4f94696df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440935#discussion_r2328705587
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    description = "Powerful batch renamer for KDE";
> +    mainProgram = "krename";
> +    homepage = "https://kde.org/applications/utilities/krename/";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [
> +      peterhoeg
> +      kuflierl
> +    ];

with lib is discouraged 
```suggestion
  meta = {
    description = "Powerful batch renamer for KDE";
    mainProgram = "krename";
    homepage = "https://kde.org/applications/utilities/krename/";
    license = lib.licenses.gpl2;
    maintainers = with lib.maintainers; [
      peterhoeg
      kuflierl
    ];
```
