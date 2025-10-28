From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batticonplus: init at 2.0.1
Date: Tue, 28 Oct 2025 11:29:47 +0000
Message-ID: <456171.rc2469174307@nixpkgs.nixlore.dev>
In-Reply-To: <456171.patch.6715f8f3f232@nixpkgs.nixlore.dev>
References: <456171@nixpkgs.nixlore.dev> <456171.patch.6715f8f3f232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456171#discussion_r2469174307
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/batticonplus/package.nix b/pkgs/by-name/ba/batticonplus/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "batticonplus";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "artist4xlibre";
> +    repo = "batticonplus";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
