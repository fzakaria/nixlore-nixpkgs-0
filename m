From: "0xAdk" <0xAdk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: n2
Date: Fri, 17 Jul 2026 01:27:42 +0000
Message-ID: <532138.c4998095305@nixpkgs.nixlore.dev>
In-Reply-To: <532138@nixpkgs.nixlore.dev>
References: <532138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532138#issuecomment-4998095305
X-GitHub-Login: 0xAdk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package with `env.NIX_BUILD_CORES = 1;` seem to fix the reproducibility problem. 

I tried to figure out exactly why using multiple cores caused an issue, but nothing I tried panned out. Could this be a general issue with parallel cargo builds?
