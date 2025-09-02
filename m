From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyssh: init at 0.2.0
Date: Tue, 02 Sep 2025 16:54:19 +0000
Message-ID: <439626.rc2316661206@nixpkgs.nixlore.dev>
In-Reply-To: <439626.patch.f509d54658e5@nixpkgs.nixlore.dev>
References: <439626@nixpkgs.nixlore.dev> <439626.patch.f509d54658e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439626#discussion_r2316661206
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyssh/package.nix b/pkgs/by-name/la/lazyssh/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Terminal-based SSH manager inspired by lazydocker and k9s - Written in go";
> +    homepage = "https://github.com/Adembc/lazyssh";
> +    license = lib.licenses.asl20;

Please add the changelog.

```suggestion
   changelog = "...";
    license = lib.licenses.asl20;
```
