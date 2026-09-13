From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pnpm: point alias to pnpm_12
Date: Sun, 13 Sep 2026 16:15:39 +0000
Message-ID: <562930.c5654460207@nixpkgs.nixlore.dev>
In-Reply-To: <562930@nixpkgs.nixlore.dev>
References: <562930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562930#issuecomment-5654460207
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out my prediction was wrong and there are a few packages that are not pinning pnpm:

[bat-extras.prettybat](https://search.nixos.org/packages?channel=unstable&show=bat-extras.prettybat&from=0&size=50&sort=relevance&type=packages&query=bat-extras.prettybat)
[bichon](https://search.nixos.org/packages?channel=unstable&show=bichon&from=0&size=50&sort=relevance&type=packages&query=bichon)
[esphome-device-builder](https://search.nixos.org/packages?channel=unstable&show=esphome-device-builder&from=0&size=50&sort=relevance&type=packages&query=esphome-device-builder)
[home-assistant-custom-lovelace-modules.weather-forecast-card](https://search.nixos.org/packages?channel=unstable&show=home-assistant-custom-lovelace-modules.weather-forecast-card&from=0&size=50&sort=relevance&type=packages&query=home-assistant-custom-lovelace-modules.weather-forecast-card)
[jxscout](https://search.nixos.org/packages?channel=unstable&show=jxscout&from=0&size=50&sort=relevance&type=packages&query=jxscout)
[matrix-authentication-service](https://search.nixos.org/packages?channel=unstable&show=matrix-authentication-service&from=0&size=50&sort=relevance&type=packages&query=matrix-authentication-service)
[murmure](https://search.nixos.org/packages?channel=unstable&show=murmure&from=0&size=50&sort=relevance&type=packages&query=murmure)
[prettier](https://search.nixos.org/packages?channel=unstable&show=prettier&from=0&size=50&sort=relevance&type=packages&query=prettier)
[rustfs](https://search.nixos.org/packages?channel=unstable&show=rustfs&from=0&size=50&sort=relevance&type=packages&query=rustfs)
[sparkle](https://search.nixos.org/packages?channel=unstable&show=sparkle&from=0&size=50&sort=relevance&type=packages&query=sparkle)
[tranquil-pds-frontend](https://search.nixos.org/packages?channel=unstable&show=tranquil-pds-frontend&from=0&size=50&sort=relevance&type=packages&query=tranquil-pds-frontend)

I'll try to pin them to `pnpm_11` (or update to `pnpm_12`?)
