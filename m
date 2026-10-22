From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 09:34:31 +0000
Message-ID: <575988.rc4346737523@nixpkgs.nixlore.dev>
In-Reply-To: <575988.rc4341432607@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.rc4341432607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4346737523
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quartus-prime-lite/quartus.nix b/pkgs/by-name/qu/quartus-prime-lite/quartus.nix
> @@ -0,0 +1,263 @@
> [...]
> +          curlOptsList = [
> +            "--user-agent"
> +            "Alterabot/1.0"
> +          ];
> +        };
> +    };
> +
> +  meta = {

Hopefully this will pass CI.
