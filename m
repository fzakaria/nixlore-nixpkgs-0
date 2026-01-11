From: "dubyatp" <dubyatp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Sun, 11 Jan 2026 16:38:07 +0000
Message-ID: <476906.c3734986443@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-3734986443
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested that wpa_supplicant seems to handle resuming from sleep/hibernation just fine without that command. It was added a _loong_ time ago ([e9b2ef9](https://github.com/NixOS/nixpkgs/commit/e9b2ef9fb7ba4582e7a51d2022e5fc30720f8962)), so it's likely no longer necessary.

Can confirm after replacing the module locally and removing this block fixes the delay as clearly restarting wpa_supplicant isn't required on wake. 

However, manually restarting wpa_supplicant does still have the 10-second delay which I wonder might point to a bigger underlying issue. But I'm satisfied for now :)
