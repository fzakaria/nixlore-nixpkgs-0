From: "GwendalBeaumont" <GwendalBeaumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wpa_supplicant: Broken EAP-TLS though wpa_supplicant
Date: Thu, 15 Jan 2026 12:29:37 +0000
Message-ID: <480355.c3754492797@nixpkgs.nixlore.dev>
In-Reply-To: <480355@nixpkgs.nixlore.dev>
References: <480355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480355#issuecomment-3754492797
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `openssl_3` system-wide, the error logs changed but the issue remains:

```
Jan 15 13:20:43 maple wpa_supplicant[1220]: wlp0s20f3: Trying to associate with 48:8b:0a:ba:a3:4e (SSID='eduroam' freq=5560 MHz)
Jan 15 13:20:43 maple kernel: wlp0s20f3: authenticated
Jan 15 13:20:43 maple kernel: wlp0s20f3: associate with 48:8b:0a:ba:a3:4e (try 1/3)
Jan 15 13:20:43 maple kernel: wlp0s20f3: associate with 48:8b:0a:ba:a3:4e (try 2/3)
Jan 15 13:20:43 maple kernel: wlp0s20f3: associate with 48:8b:0a:ba:a3:4e (try 3/3)
Jan 15 13:20:43 maple kernel: wlp0s20f3: association with 48:8b:0a:ba:a3:4e timed out
Jan 15 13:20:43 maple wpa_supplicant[1220]: wlp0s20f3: Added BSSID 48:8b:0a:ba:a3:4e into ignore list, ignoring for 10 seconds
Jan 15 13:20:43 maple wpa_supplicant[1220]: wlp0s20f3: BSSID 48:8b:0a:ba:a3:4e ignore list count incremented to 2, ignoring for 10 seconds
Jan 15 13:20:44 maple wpa_supplicant[1220]: wlp0s20f3: SME: Trying to authenticate with a0:0f:37:0d:07:ce (SSID='eduroam' freq=5320 MHz)
Jan 15 13:20:44 maple kernel: wlp0s20f3: authenticate with a0:0f:37:0d:07:ce (local address=hidden)
Jan 15 13:20:44 maple kernel: wlp0s20f3: send auth to a0:0f:37:0d:07:ce (try 1/3)
Jan 15 13:20:44 maple wpa_supplicant[1220]: wlp0s20f3: CTRL-EVENT-AUTH-REJECT a0:0f:37:0d:07:ce auth_type=0 auth_transaction=2 status_code=33 ie=dd05[...]
Jan 15 13:20:44 maple wpa_supplicant[1220]: wlp0s20f3: Added BSSID a0:0f:37:0d:07:ce into ignore list, ignoring for 10 seconds
Jan 15 13:20:44 maple wpa_supplicant[1220]: wlp0s20f3: BSSID a0:0f:37:0d:07:ce ignore list count incremented to 2, ignoring for 10 seconds
Jan 15 13:20:44 maple kernel: wlp0s20f3: a0:0f:37:0d:07:ce denied authentication (status 33)
```
