From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Wed, 30 Jul 2025 03:31:02 +0000
Message-ID: <427001.c3134744374@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3134744374
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be covered by the assertion I mentioned, right?

The workflow I'm describing is a script that does something like:
- `nixos-rebuild --target-host foobar`
- `ssh foobar 'nixos-container start'`
