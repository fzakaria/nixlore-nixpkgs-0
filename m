From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter2: 6.40 -> 6.90
Date: Mon, 05 Jan 2026 16:15:31 +0000
Message-ID: <477061.rc2662046780@nixpkgs.nixlore.dev>
In-Reply-To: <477061.patch.2ab02844b9e2@nixpkgs.nixlore.dev>
References: <477061@nixpkgs.nixlore.dev> <477061.patch.2ab02844b9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477061#discussion_r2662046780
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch b/pkgs/by-name/cn/cnijfilter2/patches/gcc15-fix.patch
> @@ -0,0 +1,15 @@
> +--- cnijfilter2-source-6.90-1/lgmon3/src/common/libcnnet2_type.h	2025-06-30 16:56:58.000000000 +1200
> ++++ cnijfilter2-source-6.90-1.new/lgmon3/src/common/libcnnet2_type.h	2025-11-02 01:38:14.944227622 +1300
> +@@ -47,8 +47,10 @@
> +   CNNET2_SETTING_FLAG_DISCOVER_PACKET_WAIT_MILLIS,         /*æ¤œç´¢ãƒ‘ã‚±ãƒƒãƒˆè¤‡æ•°é€ä¿¡æ™‚ã®å¾…ã¡æ™‚é–“*/

Technically this is Japanese in UTF-8 so I'm not sure what happened here.
