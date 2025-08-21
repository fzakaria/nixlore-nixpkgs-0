From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fex: update to qt6, make qt optional
Date: Thu, 21 Aug 2025 07:52:55 +0000
Message-ID: <432411.r3139476687@nixpkgs.nixlore.dev>
In-Reply-To: <432411@nixpkgs.nixlore.dev>
References: <432411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432411#pullrequestreview-3139476687
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fex.override { withQt = false; }` is broken:

```
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
/nix/store/mwwx1jklblgc6rs6z0nyczwfgmfk1h0m-stdenv-linux/setup: line 269: wrapQtApp: command not found
```
