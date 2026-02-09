From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-scheduler-hook: init at 0.4.0
Date: Mon, 09 Feb 2026 02:17:42 +0000
Message-ID: <471136.rc2780303684@nixpkgs.nixlore.dev>
In-Reply-To: <471136.patch.f3f77f13de9b@nixpkgs.nixlore.dev>
References: <471136@nixpkgs.nixlore.dev> <471136.patch.f3f77f13de9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471136#discussion_r2780303684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-scheduler-hook/package.nix b/pkgs/by-name/ni/nix-scheduler-hook/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mkdir -p $out/bin
> +    mv nsh $out/bin
> +    mkdir -p $out/lib
> +    mv subprojects/restclient-cpp/librestclient_cpp.so $out/lib
> +  '';
> +
> +  meta = {
> +    description = "Nix build hook that forwards remote builds to job schedulers.";

```suggestion
    description = "Nix build hook that forwards remote builds to job schedulers";
```
