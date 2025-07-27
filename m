From: "TheCataliasTNT2k" <TheCataliasTNT2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: does not accept key and cert per sops
Date: Sun, 27 Jul 2025 23:17:54 +0000
Message-ID: <428930.c3124786408@nixpkgs.nixlore.dev>
In-Reply-To: <428930@nixpkgs.nixlore.dev>
References: <428930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428930#issuecomment-3124786408
X-GitHub-Login: TheCataliasTNT2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I use this, I get something like this log output:
> 
> ```
> Jul 27 23:15:16 laura systemd[1]: Started Syncthing service.
> Jul 27 23:15:16 laura syncthing[165801]: [start] 2025/07/27 23:15:16 INFO: syncthing v1.29.5 "Gold Grasshopper" (go1.24.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade]
> Jul 27 23:15:16 laura syncthing[165801]: [start] 2025/07/27 23:15:16 INFO: Generating ECDSA key and certificate for syncthing...
> Jul 27 23:15:16 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:16 INFO: My ID: ND2Z3JF-3KOSD45-RPKHZWG-4ILIQ2T-YIYNZ2J-BI63S7J-T6YINQL-BPJKQQR
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Hashing performance is 406.66 MB/s
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Overall send rate is unlimited, receive rate is unlimited
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Using discovery mechanism: global discovery server https://discovery-lookup.syncthing.net/v2/?noannounce
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Using discovery mechanism: global discovery server https://discovery-announce-v4.syncthing.net/v2/?nolookup
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Using discovery mechanism: global discovery server https://discovery-announce-v6.syncthing.net/v2/?nolookup
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Relay listener (dynamic+https://relays.syncthing.net/endpoint) starting
> Jul 27 23:15:17 laura syncthing[165801]: 2025/07/27 23:15:17 failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 7168 kiB, got: 416 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Using discovery mechanism: IPv4 local broadcast discovery on port 21027
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Using discovery mechanism: IPv6 local multicast discovery on address [ff12::8384]:21027
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: GUI and API listening on 127.0.0.1:8006
> Jul 27 23:15:17 laura syncthing[165801]: [ND2Z3] 2025/07/27 23:15:17 INFO: Access the GUI via the following URL: http://127.0.0.1:8006/
> ```
> 
> The ID was deleted a few hours ago, so no problems there. Syncthing regenrates the certificates in this case.

This is everything (meaningful) I got in the logs.
After that, a lot of normal syncthing stuff follows.
