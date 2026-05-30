From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sure: init at 0.7.1
Date: Sat, 30 May 2026 07:21:23 +0000
Message-ID: <506299.rc3328369159@nixpkgs.nixlore.dev>
In-Reply-To: <506299.patch.7371bc37c4a9@nixpkgs.nixlore.dev>
References: <506299@nixpkgs.nixlore.dev> <506299.patch.7371bc37c4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506299#discussion_r3328369159
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/we-promise/sure/releases/tag/v${version}";
> +    description = "Personal finance app for everyone";
> +    homepage = "https://sure.am/";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [
> +      pjrm
> +    ];

I'd be happy to add myself here as a maintainer, so there's at least 2. (I'm planning on using this piece of software extensively.)

```suggestion
    maintainers = with lib.maintainers; [
      _74k1
      pjrm
    ];
```
