From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Mon, 27 Oct 2025 14:09:13 +0000
Message-ID: <439559.c3451482138@nixpkgs.nixlore.dev>
In-Reply-To: <439559@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#issuecomment-3451482138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crashes at startup on my system:
```
[27/10/2025 15:08:25] [ERROR] logger file init failed!
[27/10/2025 15:08:25] [INFO] Mod caching directory: ./Resources
[27/10/2025 15:08:25] [INFO] BeamMP Launcher v2.7.0
[27/10/2025 15:08:25] [ERROR] GET to https://backend.beammp.com/sha/launcher?branch=default&pk= failed: SSL peer certificate or SSH remote key was not OK
[27/10/2025 15:08:25] [ERROR] Curl error: SSL certificate problem: certificate rejected
[27/10/2025 15:08:25] [ERROR] GET to https://backend.beammp.com/version/launcher?branch=default&pk= failed: SSL peer certificate or SSH remote key was not OK
[27/10/2025 15:08:25] [ERROR] Curl error: SSL certificate problem: certificate rejected
[27/10/2025 15:08:25] [INFO] Launcher version is up to date. Latest version: 
[27/10/2025 15:08:25] [INFO] IMPORTANT: You MUST keep this window open to play BeamMP!
[27/10/2025 15:08:25] [ERROR] The game directory was not found.
[27/10/2025 15:08:25] [ERROR] Exception in main(): filesystem error: cannot get file size: No such file or directory [integrity.json]
[27/10/2025 15:08:25] [INFO] Closing in 5 seconds
[27/10/2025 15:08:25] [INFO] If this keeps happening, contact us on either: Forum: https://forum.beammp.com, Discord: https://discord.gg/beammp
```
