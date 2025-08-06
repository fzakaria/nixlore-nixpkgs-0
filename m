From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 138.0.7204.183-1 -> 139.0.7258.66-1
Date: Wed, 06 Aug 2025 23:27:21 +0000
Message-ID: <431610.rc2258522866@nixpkgs.nixlore.dev>
In-Reply-To: <431610.patch.25c7851b328d@nixpkgs.nixlore.dev>
References: <431610@nixpkgs.nixlore.dev> <431610.patch.25c7851b328d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431610#discussion_r2258522866
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml b/pkgs/applications/networking/browsers/chromium/ungoogled-flags.toml
> @@ -4,7 +4,6 @@ clang_use_chrome_plugins=false
>  disable_fieldtrial_testing_config=true
>  enable_hangout_services_extension=false
>  enable_mdns=false
> -enable_nacl=false

Does this mean that NACL is enabled by default?

I didn't see it mentioned in the upstream changelog, just curious.
