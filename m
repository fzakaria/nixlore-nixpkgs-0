From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove nuget-to-nix
Date: Fri, 29 Aug 2025 03:26:40 +0000
Message-ID: <437744.c3235596145@nixpkgs.nixlore.dev>
In-Reply-To: <437744@nixpkgs.nixlore.dev>
References: <437744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437744#issuecomment-3235596145
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GGG-KILLER I added an alias:

```nix
nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
```
