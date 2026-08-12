From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesla_auth: init at 0.15.0
Date: Wed, 12 Aug 2026 22:28:06 +0000
Message-ID: <551333.rc3770808911@nixpkgs.nixlore.dev>
In-Reply-To: <551333.patch.3125aa9f72f0@nixpkgs.nixlore.dev>
References: <551333@nixpkgs.nixlore.dev> <551333.patch.3125aa9f72f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551333#discussion_r3770808911
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tesla_auth/package.nix b/pkgs/by-name/te/tesla_auth/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "0.15.0";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adriankumpf";
> +    repo = "tesla_auth";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
`tag` is preferable when available.
