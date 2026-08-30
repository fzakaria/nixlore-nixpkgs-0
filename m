From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Sun, 30 Aug 2026 18:00:26 +0000
Message-ID: <548899.rc3890115186@nixpkgs.nixlore.dev>
In-Reply-To: <548899.rc3877338534@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.rc3877338534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3890115186
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch b/pkgs/by-name/lo/loops-server/disable-hardcoded-https.patch
> @@ -0,0 +1,12 @@
> +--- a/app/Providers/AppServiceProvider.php
> ++++ b/app/Providers/AppServiceProvider.php
> +@@ -155,6 +155,8 @@ class AppServiceProvider extends ServiceProvider
> + 
> +     protected function configureSecureUrls()
> +     {
> +-        URL::forceHttps(true);

ah sure, https should be the default, of couse, thank you!
