From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Fails to start with immutable /etc
Date: Sat, 05 Sep 2026 18:51:33 +0000
Message-ID: <529361.c5554033355@nixpkgs.nixlore.dev>
In-Reply-To: <529361@nixpkgs.nixlore.dev>
References: <529361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529361#issuecomment-5554033355
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Messed with this a bit: 

1. `allowAuxiliaryImperativeNetworks = false;`
2. `userControlled = true;`

Still fails with wpa_supplicant-start failing without any log output, error code 255.
