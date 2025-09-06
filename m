From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions: add philiptaron as maintainer
Date: Sat, 06 Sep 2025 15:52:10 +0000
Message-ID: <440672.rc2327766443@nixpkgs.nixlore.dev>
In-Reply-To: <440672.patch.f30874b43072@nixpkgs.nixlore.dev>
References: <440672@nixpkgs.nixlore.dev> <440672.patch.f30874b43072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440672#discussion_r2327766443
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -120,8 +120,9 @@ let
>      ];
>  
>    maintainers = [

Perhaps it's time to use a `with`?
