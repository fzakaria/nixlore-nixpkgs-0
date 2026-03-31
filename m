From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Tue, 31 Mar 2026 21:01:22 +0000
Message-ID: <504899.rc3018384238@nixpkgs.nixlore.dev>
In-Reply-To: <504899.patch.90a2e47acd60@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev> <504899.patch.90a2e47acd60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#discussion_r3018384238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1566,9 +1596,8 @@
>      "enocean" =
>        ps: with ps; [
>          aiousbwatcher
> -        enocean

also a candidate for removal
