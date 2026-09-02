From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Wed, 02 Sep 2026 10:33:56 +0000
Message-ID: <557451.c5508204342@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#issuecomment-5508204342
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if `/etc/tunables.conf` will cause trouble with the Nix model where many different versions share the same filesystem.
> Specific tunable settings and the /etc/tunables.conf file format and path are not part of the stable library interfaces and may change between releases.
