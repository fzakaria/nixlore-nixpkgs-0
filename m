From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: fix python bindings detection when cross-compiling
Date: Wed, 25 Nov 2026 13:13:52 +0000
Message-ID: <592986.c7163476065@nixpkgs.nixlore.dev>
In-Reply-To: <592986@nixpkgs.nixlore.dev>
References: <592986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592986#issuecomment-7163476065
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding a python3 in native inputs maybe work

No, that didn't work. Actually, `python3Packages.setuptools` already pulls `buildPackages.python3` into the build inputs.
