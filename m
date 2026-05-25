From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peertube: fix security issue on stable
Date: Mon, 25 May 2026 07:26:38 +0000
Message-ID: <523452.rc3296676873@nixpkgs.nixlore.dev>
In-Reply-To: <523452.patch.de9575c19f58@nixpkgs.nixlore.dev>
References: <523452@nixpkgs.nixlore.dev> <523452.patch.de9575c19f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523452#discussion_r3296676873
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-WbZFOOvX6WzKB9tszxJl6z+V6cDBH6Y2SjoxF17WvUo=";
>    };
>  
> +  patches = [
> +    ./sql-injection-fix.patch

It would be nice to link the issue here for more context:

```suggestion
    # https://github.com/Chocobozzz/PeerTube/issues/7622
    ./sql-injection-fix.patch
```
