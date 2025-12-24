From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress: 53.06 -> 53.08
Date: Wed, 24 Dec 2025 05:07:38 +0000
Message-ID: <473773.rc2644809622@nixpkgs.nixlore.dev>
In-Reply-To: <473773.patch.4a07a768f52b@nixpkgs.nixlore.dev>
References: <473773@nixpkgs.nixlore.dev> <473773.patch.4a07a768f52b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473773#discussion_r2644809622
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -18,7 +18,7 @@
>    expect,
>    xvfb-run,
>    writeText,
> -  enableStoneSense ? false,
> +  enableStoneSense ? enableDFHack,

Prevents a duplicate build of dfhack.
