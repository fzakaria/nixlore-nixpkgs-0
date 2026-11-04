From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Wed, 04 Nov 2026 14:13:42 +0000
Message-ID: <583190.rc4468606011@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4468606011
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # or instead of the postPatch above, maybe it makes sense to do
> +  # preCheck = ''
> +  # export HOME=/root
> +  # '';
> +
> +  meta = with lib; {
> +    description = "C++11 multiplatform utility library ";
> +    homepage = "https://github.com/msora/corrade";

```suggestion
    homepage = "https://github.com/mosra/corrade";
```
