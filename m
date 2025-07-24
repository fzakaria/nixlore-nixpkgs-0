From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.fw-fanctrl: add package option and refactor using lib.attrsets.recursiveUpdate
Date: Thu, 24 Jul 2025 13:22:31 +0000
Message-ID: <428029.c3113464543@nixpkgs.nixlore.dev>
In-Reply-To: <428029@nixpkgs.nixlore.dev>
References: <428029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428029#issuecomment-3113464543
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I tried running the formatters, but I am not sure what I am doing wrong 😓~~
Seems like he didn't like this notation
```nix
environment.systemPackages = [
  cfg.package
]
++ (with pkgs; [
  fw-ectool
]);
```
Since it is just one additional package, I dropped the `with` syntax with the separated lists.
