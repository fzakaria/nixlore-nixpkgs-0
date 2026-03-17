From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coolercontrol: 3.1.1 -> 4.1.0
Date: Tue, 17 Mar 2026 22:14:20 +0000
Message-ID: <500680.c4078300046@nixpkgs.nixlore.dev>
In-Reply-To: <500680@nixpkgs.nixlore.dev>
References: <500680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500680#issuecomment-4078300046
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[2026-03-17T21:44:37Z INFO  coolercontrold::repositories::hwmon::devices] Could not read PCI ID database: file not found, device name information will be limited
```

https://github.com/ilya-zlobintsev/pci-id-parser/blob/1b11f765d86dead786818b51b5c5da18a9b6d0a5/src/lib.rs#L20-L24

Unless there is some rust magic here that I'm not aware of, that "nix-compatible file path" does *nothing* on its own. Will patch that I guess…
