From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-media-player: 1.12.0 -> ???
Date: Fri, 28 Nov 2025 02:02:07 +0000
Message-ID: <465340.c3587686940@nixpkgs.nixlore.dev>
In-Reply-To: <465340@nixpkgs.nixlore.dev>
References: <465340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3587686940
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just get a spinner in the window. There are more logs in `~/Library/Logs/Jellyfin Media Player`. I see this repeating when I try to connect:
```
2025-11-27 20:58:08.392 [info] unknown @ 0 - JS: qrc:///web-client/extension/find-webclient.js:7 Checking connectivity to: https://<hostname>/jellyfin
2025-11-27 20:58:08.631 [warning] unknown @ 0 - resolveUrl: error: "SSL handshake failed: The issuer certificate of a locally looked up certificate could not be found"
2025-11-27 20:58:08.651 [warning] unknown @ 0 - checkServerConnectivity: error: "SSL handshake failed: The issuer certificate of a locally looked up certificate could not be found"
```
Which is weird because the certificate is a valid certificate provisioned from Let’s Encrypt using the `security.acme` module.
