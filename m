From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/crowdsec: Use sensible defaults so that the module does not fail when simply enabling it
Date: Fri, 26 Sep 2025 10:00:27 +0000
Message-ID: <445342.c3337827367@nixpkgs.nixlore.dev>
In-Reply-To: <445342@nixpkgs.nixlore.dev>
References: <445342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445342#issuecomment-3337827367
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.crowdsec.settings.general.lapi.credentialsFile = "/var/lib/crowdsec/lapi-credentials.yaml" 

@nicomem may I ask why you choose this path? According to the [official default linux config](https://github.com/crowdsecurity/crowdsec/blob/master/config/config.yaml#L44) it's added to `/etc/crowdsec`. Would you agree if I use `/etc/crowdsec/local_api_credentials.yaml` as the default `credentialsFilePath`?
