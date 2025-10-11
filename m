From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rpki-client: init at 9.6
Date: Sat, 11 Oct 2025 08:18:00 +0000
Message-ID: <446920.rc2422603552@nixpkgs.nixlore.dev>
In-Reply-To: <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
References: <446920@nixpkgs.nixlore.dev> <446920.patch.9d92fd53206c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446920#discussion_r2422603552
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpki-client/package.nix b/pkgs/by-name/rp/rpki-client/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rpki-client";
> +  version = "9.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "rpki-client";
> +    repo = "rpki-client-portable";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = version;
```
