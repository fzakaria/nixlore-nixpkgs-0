From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] music-assistant: replace all pre-compiled binaries, music-assistant: bring back airplay support
Date: Sat, 07 Mar 2026 05:17:52 +0000
Message-ID: <492341.c4015611079@nixpkgs.nixlore.dev>
In-Reply-To: <492341@nixpkgs.nixlore.dev>
References: <492341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492341#issuecomment-4015611079
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-darwin doesn't even get as far as I'm getting on linux:

```console
$ nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.1.203
[08:57:11.061] main:480 Binding to 192.168.1.101 [en0] with mask 0xffffff00
WARNING: /nix/store/xx3b40mrg05qlm8ibnxvz8v3yn558l4c-libraop-0-unstable-2026-02-09/bin/cliraop is loading libcrypto in an unsafe way
Abort trap: 6              nix run github:SuperSandro2000/nixpkgs/music-assistant-airplay#libraop -- -pair 192.168.1.203
```

Confirmed that a non-nix source build works on aarch64-darwin (successfully streams a song).
