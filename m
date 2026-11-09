From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.17.0 -> 0.18.0
Date: Mon, 09 Nov 2026 12:56:23 +0000
Message-ID: <585349.c6740595637@nixpkgs.nixlore.dev>
In-Reply-To: <585349@nixpkgs.nixlore.dev>
References: <585349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585349#issuecomment-6740595637
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't broken @matthiasbeyer 

It depends on `radicle-node` that is marked unsecure

Need to test with

```
nixpkgs-review pr 585349 --extra-nixpkgs-config '{ permittedInsecurePackages = [ "radicle-node-1.10.3" ]; }'
```
