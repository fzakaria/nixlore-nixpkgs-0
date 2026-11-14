From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantpaper: 3.0.11 -> 4.0.3
Date: Sat, 14 Nov 2026 20:49:44 +0000
Message-ID: <587986.rc4575587635@nixpkgs.nixlore.dev>
In-Reply-To: <587986.rc4575421264@nixpkgs.nixlore.dev>
References: <587986@nixpkgs.nixlore.dev> <587986.rc4575421264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587986#discussion_r4575587635
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
> @@ -94,6 +97,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>      ]
>      ++ runtimeExecDeps;
>  
> +  # The upstream GUI test suite aborts in the Nix build sandbox.
> +  doCheck = false;

i see. i did not know that, I assumed they would fail since they are run in a headless env. I must confess idk how gui testing usually works though
