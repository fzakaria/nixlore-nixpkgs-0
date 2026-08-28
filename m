From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] loops-server: init at 1.0.0-beta.14; nixos/loops-server: init
Date: Fri, 28 Aug 2026 02:00:29 +0000
Message-ID: <548899.rc3877338534@nixpkgs.nixlore.dev>
In-Reply-To: <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
References: <548899@nixpkgs.nixlore.dev> <548899.patch.62badd8edbf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548899#discussion_r3877338534
X-GitHub-Login: lucasew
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

if you make this opt-out instead that would be a good upstream
