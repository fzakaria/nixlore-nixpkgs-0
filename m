From: "Mop-u" <Mop-u@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quartus-prime-{standard,pro}: init
Date: Thu, 22 Oct 2026 12:25:13 +0000
Message-ID: <575988.rc4348267497@nixpkgs.nixlore.dev>
In-Reply-To: <575988.rc4341432607@nixpkgs.nixlore.dev>
References: <575988@nixpkgs.nixlore.dev> <575988.rc4341432607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575988#discussion_r4348267497
X-GitHub-Login: Mop-u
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

I'll have a look at this today, `meta` override sounds good to me
