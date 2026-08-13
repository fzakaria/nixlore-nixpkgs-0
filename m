From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: drop
Date: Thu, 13 Aug 2026 18:29:51 +0000
Message-ID: <552346.c5284813787@nixpkgs.nixlore.dev>
In-Reply-To: <552346@nixpkgs.nixlore.dev>
References: <552346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552346#issuecomment-5284813787
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really know what this file is for, so sorry if this is silly, but does anything need to be done about [this line](https://github.com/NixOS/nixpkgs/blob/cd6c449f9e36a9f131e5db74679f7e6621d18081/pkgs/stdenv/freebsd/bootstrap-tools-spurious.txt#L2638) in `pkgs/stdenv/freebsd.bootstrap-tools-spurious.txt`?

no, i don't think so. i believe that's related to terminfo, which i don't think this should meaningfully affect at all. my presumption is that that's part of the general terminfo database. there are plenty of ""terminals"" listed there we don't package.
