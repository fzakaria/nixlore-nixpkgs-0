From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/facter: add documentation
Date: Tue, 23 Dec 2025 15:00:32 +0000
Message-ID: <473594.c3686940875@nixpkgs.nixlore.dev>
In-Reply-To: <473594@nixpkgs.nixlore.dev>
References: <473594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473594#issuecomment-3686940875
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual build and inspected:

```
~/git/nixpkgs facter
nix-shell-env % nix-build nixos/release.nix -A manual.x86_64-linux
Finished at 15:00:19 after 1s
/nix/store/gn9axmw9z3db6vzqpx7dqjvsg3msfd8g-nixos-manual-html
```
