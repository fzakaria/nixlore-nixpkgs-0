From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: run all commands through a single FHS environment
Date: Wed, 12 Aug 2026 15:53:35 +0000
Message-ID: <551010.c5269178933@nixpkgs.nixlore.dev>
In-Reply-To: <551010@nixpkgs.nixlore.dev>
References: <551010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551010#issuecomment-5269178933
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some things I don't totally understand about this so maybe a dumb question... I have this setting:
```
programs.nix-ld.enable = true;
```
Which I think enables using the non-FHS version. This change seems to only have the FHS version. I suppose I could just use the FHS version, but I'm not sure if I should since I don't need to.
I think at one point we offered both the FHS & non-FHS packages.
