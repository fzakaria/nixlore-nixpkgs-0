From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 21 Jun 2026 15:13:45 +0000
Message-ID: <453273.c4762396943@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-4762396943
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR title suggests that it is work-in-progress and shouldn't be merged.
> @andrewzah Are you facing any challenge implementing this change?

I renamed it, but I had WIP in the title as I wanted feedback on the implementation, as this affects a large amount of packages, and as noted above, only older versions of openssl are fips validated.

> Nixpkgs-provided packages are expected to include security patches. Insecure pavkages will be marked insecure and eventually removed.
> 
> If we would like to add OpenSSL 3.1.2 to Nixpkgs, its maintainers and maintainer teams will be in charge of applying the security patches.

I'll remove the reference to openssl 3.1.2 in all-packages.nix. I'm also fine with marking openssl-fips (v3.1.2) as insecure.
