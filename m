From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: split man & info outputs
Date: Sun, 08 Feb 2026 13:38:21 +0000
Message-ID: <488315.c3867188346@nixpkgs.nixlore.dev>
In-Reply-To: <488315@nixpkgs.nixlore.dev>
References: <488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488315#issuecomment-3867188346
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is that?

Confguration:
```
{ pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/scan/not-detected.nix>
    <nixpkgs/nixos/modules/profiles/hardened.nix>
  ];
```
