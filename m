From: "Librist-org" <Librist-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pmbootstrap: can't find envkernel.sh
Date: Fri, 06 Mar 2026 18:05:42 +0000
Message-ID: <497134.c4013202399@nixpkgs.nixlore.dev>
In-Reply-To: <497134@nixpkgs.nixlore.dev>
References: <497134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497134#issuecomment-4013202399
X-GitHub-Login: Librist-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it can be useful: installation from git works on NixOS. See https://wiki.postmarketos.org/wiki/Pmbootstrap/Installation

I added the following necessary packages to `configuration.nix`:
```
python312
python312Packages.tomli
multipath-tools
openssl
```
