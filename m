From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.color-matcher: init at 0.6.0
Date: Fri, 12 Sep 2025 14:05:09 +0000
Message-ID: <436461.rc2344371454@nixpkgs.nixlore.dev>
In-Reply-To: <436461.patch.02720349e3a5@nixpkgs.nixlore.dev>
References: <436461@nixpkgs.nixlore.dev> <436461.patch.02720349e3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436461#discussion_r2344371454
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-matcher/default.nix b/pkgs/development/python-modules/color-matcher/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  postPatch = ''
> +    ln -s */requires.txt requirements.txt
> +  '';
> +
> +  meta = {
> +    description = "Package enabling color transfer across images";
> +    homepage = "https://pypi.org/project/color-matcher/";
> +    license = lib.licenses.gpl3Only;

https://github.com/hahnec/color-matcher/blob/8c96eeb234f6a5e87d21aeb30d4790cf11c2682b/LICENSE#L637-L640
```suggestion
    license = lib.licenses.gpl3Plus;
```
