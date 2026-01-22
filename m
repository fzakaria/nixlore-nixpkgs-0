From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Thu, 22 Jan 2026 23:38:03 +0000
Message-ID: <476822.c3787317251@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3787317251
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `buildPackages.python3.pythonOnBuildForHost.pythonOnTargetForTarget`

Are you saying this attribute is evaluated when (e.g) `pkgsCross.armv7l-hf-multiplatform.buildPackages.python3.pkgs.setuptools-rust` is evaluated? I'm not sure I understand why. In general I don't understand what should be the purpose of this attribute.
