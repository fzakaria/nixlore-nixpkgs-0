From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-adi: 0.12.0-1.3.1-1 -> 0.12.0-1.3.1-2
Date: Tue, 09 Jun 2026 17:03:24 +0000
Message-ID: <529942.rc3382459005@nixpkgs.nixlore.dev>
In-Reply-To: <529942.rc3382303907@nixpkgs.nixlore.dev>
References: <529942@nixpkgs.nixlore.dev> <529942.rc3382303907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529942#discussion_r3382459005
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
> @@ -7,12 +7,12 @@
> [...]
> -  version = "0.12.0-1.3.1-1";
> +  version = "0.12.0-1.3.1-2";
>    src = fetchFromGitHub {
>      owner = "analogdevicesinc";
>      repo = "openocd";
> -    tag = "0.12.0-1.3.1-1";
> -    hash = "sha256-e25mAxUmbF/hZC+aWRMt9HdwKY0FClNrZXwP3888Z9A=";
> +    tag = "0.12.0-1.3.1-2";

Nice to make your acquaintance.
I'm afraid `openocd.version` currently points to `0.12.0`, which does not even exist in the analogdevices fork.
