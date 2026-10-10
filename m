From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc: alpha4 -> nightly-2026-11-09-9e85de7
Date: Sat, 10 Oct 2026 19:48:01 +0000
Message-ID: <564994.rc4238977526@nixpkgs.nixlore.dev>
In-Reply-To: <564994.rc4054049522@nixpkgs.nixlore.dev>
References: <564994@nixpkgs.nixlore.dev> <564994.rc4054049522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564994#discussion_r4238977526
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/build.zig.zon.nix b/pkgs/by-name/ro/roc/build.zig.zon.nix
> @@ -0,0 +1,84 @@
> [...]
> +    aarch64-darwin = {
> +      name = "N-V-__8AAI7KVRG6J1Tp9i70olobTIwsFtoF_O54b2H3PnHZ";
> +      path = fetchzip {
> +        url = "https://github.com/roc-lang/roc-bootstrap/releases/download/llvm-21.1.8-scaling-2/aarch64-macos-none.tar.xz";
> +        hash = "sha256-KuB1/tJhRhEl6crTIbnYo/+s1D/pVbaJApjS8/Iy4mo=";
> +      };
> +    };
> +  };

while i agree this isn't *great*, i do agree that it would require a lot more messiness to try to link with our own llvm given the libstdc++ / libc++ mismatch. this would be great to see long-term (e.g. if we can have roc link dynamically to libLLVM.so), but i don't think this is a blocker here.
