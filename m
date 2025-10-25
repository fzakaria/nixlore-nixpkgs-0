From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] still: init at 0.0.7
Date: Sat, 25 Oct 2025 08:59:40 +0000
Message-ID: <453779.rc2462677232@nixpkgs.nixlore.dev>
In-Reply-To: <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
References: <453779@nixpkgs.nixlore.dev> <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453779#discussion_r2462677232
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "still";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "faergeek";
> +    repo = "still";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
