From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-plugins: init at 0.2.3
Date: Fri, 19 Sep 2025 20:31:22 +0000
Message-ID: <443828.rc2364468493@nixpkgs.nixlore.dev>
In-Reply-To: <443828.r3247019533@nixpkgs.nixlore.dev>
References: <443828@nixpkgs.nixlore.dev> <443828.r3247019533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443828#discussion_r2364468493
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tabs/package.nix b/pkgs/by-name/md/mdbook-tabs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdbook-tabs";
> +  version = "0.2.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "RustForWeb";
> +    repo = "mdbook-plugins";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
The repository uses v0.2.3 as the tag, not just 0.2.3.
