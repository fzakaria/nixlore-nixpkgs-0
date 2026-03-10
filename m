From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog-7_0: Init at 7.0.0
Date: Tue, 10 Mar 2026 21:50:43 +0000
Message-ID: <461231.rc2914672616@nixpkgs.nixlore.dev>
In-Reply-To: <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
References: <461231@nixpkgs.nixlore.dev> <461231.patch.fb465265edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461231#discussion_r2914672616
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2872,8 +2872,10 @@ with pkgs;
>    inherit
>      ({
>        graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
> +      graylog-7_0 = callPackage ../tools/misc/graylog/7.0.nix { };

we should make it simple, like graylog-6.0
