From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 27 Jan 2026 00:42:51 +0000
Message-ID: <446307.c3802487260@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3802487260
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Jan 26 15:23:28 x crowdsec[132476]: time="2026-01-26T15:23:28-07:00" level=fatal msg="loading api client: while reading yaml file: open /var/lib/crowdsec/local_api_credentials.yaml: no such file or directory"

That's... odd. @joseph-long could you please
1. stop the service
2. Remove the `/etc/crowdsec` and `/var/lib/crowdsec` directory completely
3. Restart the service
and tell me if the error still persists?
