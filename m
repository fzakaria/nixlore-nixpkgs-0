From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rchitect: 0.4.10 -> 0.5.2, python3Packages.radian: 0.6.15 -> 0.7.1, radianWrapper: Convert to structuredAttrs
Date: Sat, 07 Nov 2026 21:59:01 +0000
Message-ID: <574718.c6713559246@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718#issuecomment-6713559246
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @savyajha and @pbsds 
`radianWrapper` broke after this was merged. Everything builds of course, and pkgs.radian works as expected. However, when I try to run the radian binary from radianWrapper, it fails with an error:

> /nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/bin/python3.14: No module named radian

This is really weird, somehow the wrapper strips the python libs from the python env? I don't know what's going on but it's not working. Any ideas?
