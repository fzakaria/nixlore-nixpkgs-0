From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macism: init at 3.0.10
Date: Mon, 08 Dec 2025 01:59:43 +0000
Message-ID: <468384.rc2596825303@nixpkgs.nixlore.dev>
In-Reply-To: <468384.patch.6599d452af10@nixpkgs.nixlore.dev>
References: <468384@nixpkgs.nixlore.dev> <468384.patch.6599d452af10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468384#discussion_r2596825303
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macism/package.nix b/pkgs/by-name/ma/macism/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "macism";
> +  version = "3.0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "laishulu";
> +    repo = "macism";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
One more thing I didn't catch the first time around, sorry. After that it should be everything.

https://github.com/NixOS/nixpkgs/blob/b7da1723356bf97098dc5fd2e86d9a4db43cddaa/doc/build-helpers/fetchers.chapter.md?plain=1#L770-L771
