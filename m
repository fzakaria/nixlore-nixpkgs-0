From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 138.0.7204.183-1 -> 139.0.7258.66-1
Date: Wed, 06 Aug 2025 23:29:41 +0000
Message-ID: <431610.rc2258525152@nixpkgs.nixlore.dev>
In-Reply-To: <431610.rc2258522866@nixpkgs.nixlore.dev>
References: <431610@nixpkgs.nixlore.dev> <431610.rc2258522866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431610#discussion_r2258525152
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml b/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
> @@ -4,7 +4,6 @@ clang_use_chrome_plugins=false
>  disable_fieldtrial_testing_config=true
>  enable_hangout_services_extension=false
>  enable_mdns=false
> -enable_nacl=false

See https://github.com/ungoogled-software/ungoogled-chromium/pull/3415

> enable_nacl has been removed from flags.gn since it has been removed in the changes under [(270939662)](https://issuetracker.google.com/issues/270939662)
