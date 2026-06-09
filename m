From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-adi: 0.12.0-1.3.1-1 -> 0.12.0-1.3.1-2
Date: Tue, 09 Jun 2026 17:10:41 +0000
Message-ID: <529942.rc3382503269@nixpkgs.nixlore.dev>
In-Reply-To: <529942.rc3382303907@nixpkgs.nixlore.dev>
References: <529942@nixpkgs.nixlore.dev> <529942.rc3382303907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529942#discussion_r3382503269
X-GitHub-Login: prusnak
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

No, the value is overridden on line 10 and the new value is used.

Old value is available as `old.version`.
