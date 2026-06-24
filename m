From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: libGLX_mesa returns NULL FBConfigs after llvm-21.1.8 toolchain drift on nixpkgs-unstable
Date: Wed, 24 Jun 2026 05:28:41 +0000
Message-ID: <518574.c4786177396@nixpkgs.nixlore.dev>
In-Reply-To: <518574@nixpkgs.nixlore.dev>
References: <518574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518574#issuecomment-4786177396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/run/opengl-driver` impurity is an unfortunate thing.  (there's no perfect solution in that case, apparently)
