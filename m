From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-06-27
Date: Wed, 08 Jul 2026 15:21:12 +0000
Message-ID: <535855.c4916362584@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855#issuecomment-4916362584
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like this originates from `inputs.vscode-server.nixosModules.default`.

@mweinelt  Thank you, you are right, with this lines commented I have no issues
```
  # inputs.vscode-server.url = "github:nix-community/nixos-vscode-server";
  # inputs.vscode-server.inputs.nixpkgs.follows = "nixpkgs";
```
