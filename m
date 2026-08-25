From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotmatch: init at 0.2.2
Date: Tue, 25 Aug 2026 13:47:07 +0000
Message-ID: <555413.rc3853617879@nixpkgs.nixlore.dev>
In-Reply-To: <555413.patch.eb186d30bd2d@nixpkgs.nixlore.dev>
References: <555413@nixpkgs.nixlore.dev> <555413.patch.eb186d30bd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555413#discussion_r3853617879
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dotmatch/package.nix b/pkgs/by-name/do/dotmatch/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "assaycode"
> +    "dotmatch"
> +    "quickdna"
> +  ];
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];

```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
I missed this in my first review.
