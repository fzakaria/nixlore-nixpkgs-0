From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Mon, 23 Feb 2026 12:12:57 +0000
Message-ID: <476455.rc2840541131@nixpkgs.nixlore.dev>
In-Reply-To: <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev> <476455.patch.add0b2ae1423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#discussion_r2840541131
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/cmake/Findzstd.cmake b/pkgs/by-name/tr/tracy/cmake/Findzstd.cmake
> @@ -0,0 +1,7 @@
> +# nixpkgs `zstd` provides `zstd::libzstd` but tracy links against `libzstd`.
> +#
> +# Using CONFIG mode bypasses FindPackate modules, so this won't recurse.

```suggestion
# Using CONFIG mode bypasses FindPackage modules, so this won't recurse.
```
