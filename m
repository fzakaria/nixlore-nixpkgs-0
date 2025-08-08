From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Fri, 08 Aug 2025 18:36:12 +0000
Message-ID: <427863.rc2263756339@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2263756339
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "goldfish";
> +  version = "17.11.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "XmacsLabs";
> +    repo = "goldfish";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
for a tag use tag
