From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swt
Date: Sat, 15 Nov 2025 06:47:36 +0000
Message-ID: <459322.c3536116647@nixpkgs.nixlore.dev>
In-Reply-To: <459322@nixpkgs.nixlore.dev>
References: <459322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459322#issuecomment-3536116647
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a temporary fix: `NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-Wno-error";`

This can fix swt on master

Now master branch is affected
