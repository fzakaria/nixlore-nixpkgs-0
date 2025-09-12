From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.color-matcher: init at 0.6.0
Date: Fri, 12 Sep 2025 16:21:38 +0000
Message-ID: <436461.rc2344780232@nixpkgs.nixlore.dev>
In-Reply-To: <436461.patch.02720349e3a5@nixpkgs.nixlore.dev>
References: <436461@nixpkgs.nixlore.dev> <436461.patch.02720349e3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436461#discussion_r2344780232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-matcher/default.nix b/pkgs/development/python-modules/color-matcher/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  postPatch = ''
> +    ln -s */requires.txt requirements.txt
> +  '';
> +
> +  meta = {
> +    description = "Package enabling color transfer across images";
> +    homepage = "https://pypi.org/project/color-matcher/";

```suggestion
    homepage = "https://github.com/hahnec/color-matcher";
```
