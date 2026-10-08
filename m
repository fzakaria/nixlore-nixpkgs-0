From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyobjc-core: 11.1 -> 13.1
Date: Thu, 08 Oct 2026 08:07:00 +0000
Message-ID: <571501.c6055576522@nixpkgs.nixlore.dev>
In-Reply-To: <571501@nixpkgs.nixlore.dev>
References: <571501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571501#issuecomment-6055576522
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A selective build passes, including Python 3.15:

```sh
nix build .#python31{3,4,5}Packages.pyobjc-{core,framework-{ApplicationServices,Cocoa,Core{Audio,Bluetooth,Text},Quartz,Security,WebKit,libdispatch}}
```

Full `nixpkgs-review` pending as it pulls in a full `nodejs` bootstrap, `ffmpeg-full`, and a few more heavy derivations.
