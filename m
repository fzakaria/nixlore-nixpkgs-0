From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: unpin nodejs_22
Date: Fri, 20 Nov 2026 17:19:02 +0000
Message-ID: <590715.c7045922516@nixpkgs.nixlore.dev>
In-Reply-To: <590715@nixpkgs.nixlore.dev>
References: <590715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590715#issuecomment-7045922516
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, utf-8-validate has no prebuild on aarch64-linux so it was built with node-gyp 8, which needs distutils and python 3.14 doesn't ship it. added setuptools to the python in nativeBuildInputs, builds fine now.
