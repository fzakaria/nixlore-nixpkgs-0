From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] junixsocket{,-native}-common: init at 2.10.1
Date: Thu, 14 Aug 2025 20:56:58 +0000
Message-ID: <427538.c3189852198@nixpkgs.nixlore.dev>
In-Reply-To: <427538@nixpkgs.nixlore.dev>
References: <427538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427538#issuecomment-3189852198
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more nitpick: for some reason the `meta` attributes are not passed to the final derivation:
```
nix-repl> :p junixsocket-common.meta
{
  available = true;
  broken = false;
  insecure = false;
  maintainers = [ ];
  name = "com_kohlschutter_junixsocket_junixsocket-common-2.10.1";
  outputsToInstall = [ "out" ];
  position = "/home/nickcao/Projects/nixpkgs/pkgs/build-support/fetchmavenartifact/default.nix:82";
  unfree = false;
  unsupported = false;
}
```
