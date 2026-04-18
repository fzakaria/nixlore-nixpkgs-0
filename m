From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easylpac: init at 0.8.0.2
Date: Sat, 18 Apr 2026 18:05:51 +0000
Message-ID: <511079.rc3105601085@nixpkgs.nixlore.dev>
In-Reply-To: <511079.patch.76ac4c0d624c@nixpkgs.nixlore.dev>
References: <511079@nixpkgs.nixlore.dev> <511079.patch.76ac4c0d624c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511079#discussion_r3105601085
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easylpac/package.nix b/pkgs/by-name/ea/easylpac/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  meta = {
> +    description = "GUI frontend for lpac, a C-based eUICC LPA";
> +    homepage = "https://github.com/creamlike1024/EasyLPAC";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ stargate01 ];
> +    mainProgram = "EasyLPAC";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

ight, let's revert my suggestion, because in Nixpkgs `lpac` itself doesn't evaluate on Darwin
```suggestion
    platforms = lib.platforms.linux;
```
