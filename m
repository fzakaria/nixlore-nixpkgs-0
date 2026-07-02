From: "rsa4046" <rsa4046@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rstudio
Date: Thu, 02 Jul 2026 13:36:55 +0000
Message-ID: <536357.c4866338695@nixpkgs.nixlore.dev>
In-Reply-To: <536357@nixpkgs.nixlore.dev>
References: <536357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536357#issuecomment-4866338695
X-GitHub-Login: rsa4046
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have identical issue AFAICT building `rstudio-2026.04.0+526` (stalls indefinitely close to completion);  am also on unstable:

    $ nix-info -m --host-os
      - system: `"x86_64-linux"`
      - host os: `Linux 7.1.0, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
      - multi-user?: `yes`
      - sandbox: `yes`
      - version: `nix-env (Nix) 2.34.7`
      - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`
