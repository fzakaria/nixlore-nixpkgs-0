From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] segger-jlink: drop
Date: Mon, 06 Oct 2025 06:26:30 +0000
Message-ID: <447868.c3370084353@nixpkgs.nixlore.dev>
In-Reply-To: <447868@nixpkgs.nixlore.dev>
References: <447868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447868#issuecomment-3370084353
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Command line binaries should be added to the headless package:

```bash
mv JLinkExe JLinkRTTClientExe JLinkRTTLoggerExe JRunExe J*CLExe ETC GDBServer Firmwares $out/opt/SEGGER/JLink
```
