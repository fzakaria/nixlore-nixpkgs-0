From: "Stefterv" <Stefterv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Mon, 02 Feb 2026 15:07:13 +0000
Message-ID: <466611.rc2754816209@nixpkgs.nixlore.dev>
In-Reply-To: <466611.rc2754697789@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.rc2754697789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2754816209
X-GitHub-Login: Stefterv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/skip-distributable.patch b/pkgs/by-name/pr/processing/skip-distributable.patch
> @@ -0,0 +1,24 @@
> +diff --git a/app/build.gradle.kts b/app/build.gradle.kts

Just also noticed that on the latest commit this has been refactored a bit. Could you check if it happens to be working rn
