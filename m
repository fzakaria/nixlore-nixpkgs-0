From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogled-chromium: 142.0.7444.59-1 fails to launch
Date: Wed, 05 Nov 2025 16:29:31 +0000
Message-ID: <458848.c3492189319@nixpkgs.nixlore.dev>
In-Reply-To: <458848@nixpkgs.nixlore.dev>
References: <458848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458848#issuecomment-3492189319
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this with `ungoogled-chromium` version `142.0.7444.59-1` and can confirm it to be fixed with `142.0.7444.59-2`. See https://github.com/ungoogled-software/ungoogled-chromium/issues/3529

This should not be affecting vanilla `chromium` however. Can you maybe check that again?

Until `nixos-unstable` [advances](https://nixpkgs-tracker.ocfox.me/?pr=458231) you can try switching to `ungoogled-chromium` from `nixos-unstable-small`
