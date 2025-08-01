From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 00:57:42 +0000
Message-ID: <429989.rc2246649926@nixpkgs.nixlore.dev>
In-Reply-To: <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2246649926
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "wayland-bongocat";
> +  version = "1.2.1";
> +  src = fetchFromGitHub {
> +    owner = "saatvik333";
> +    repo = "wayland-bongocat";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
