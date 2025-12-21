From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 21 Dec 2025 21:58:53 +0000
Message-ID: <446307.c3679598303@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3679598303
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@M0ustach3 may I ask why you added that many options in the `serviceConfig` for the services? For example:
```
              PrivateUsers = true;
              ProtectHome = true;
              PrivateTmp = true;
              PrivateDevices = true;
              ProtectHostname = true;
              ProtectClock = true;
```
Compared to the [service file](https://github.com/crowdsecurity/crowdsec/blob/master/debian/crowdsec.service) of the official repo you've added a lot more options.
