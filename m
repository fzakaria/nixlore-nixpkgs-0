From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 10.0.2 -> 10.0.3
Date: Sat, 23 May 2026 22:19:14 +0000
Message-ID: <521752.rc3293556380@nixpkgs.nixlore.dev>
In-Reply-To: <521752.rc3293554517@nixpkgs.nixlore.dev>
References: <521752@nixpkgs.nixlore.dev> <521752.rc3293554517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521752#discussion_r3293556380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kicad/versions.nix b/pkgs/by-name/ki/kicad/versions.nix
> @@ -3,22 +3,22 @@
> [...]
> +      version = "10.0.3";
>        libSources = {
> -        symbols.rev = "f31042c9759771f10754f02e54344dee750692b1";
> +        symbols.rev = "299c330ab364cfc3989d1ab6e82f1eabb9ddd915";
>          symbols.sha256 = "05h8dbygch2kp4s5ikspxngwv999j7jwsiwm4pzwwcrir7dqzdfl";
> -        templates.rev = "db5a3e2a99d5200cabfb03199fe28a5f3ba59191";
> +        templates.rev = "a7e1a3ae6255d8d9aaff13e58adf3a0d78cb90c9";
>          templates.sha256 = "0zs29zn8qjgxv0w1vyr8yxmj02m8752zagn4vcraqgik46dwg2id";

Apparently templates sometimes does not change the hash https://github.com/NixOS/nixpkgs/commit/cde6c3b7d7ffdcc3d8a81ec811126b76b89b1386 🤔
