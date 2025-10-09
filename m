From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Thu, 09 Oct 2025 09:53:32 +0000
Message-ID: <449925.c3385078394@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#issuecomment-3385078394
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`raspinfo` tries to run a bunch of stuff (after adding `bashNonInteractive` to `buildInputs`, allowing the shebang to be patched):
```
<redacted>/result/bin/raspinfo: line 196: apt-cache: command not found
<redacted>/result/bin/raspinfo: line 208: ifconfig: command not found
<redacted>/result/bin/raspinfo: line 215: lsusb: command not found
<redacted>/result/bin/raspinfo: line 137: aplay: command not found
```
Maybe more after it asked for sudo and I aborted it.
