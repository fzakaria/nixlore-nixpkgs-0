From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-efi: 1.15.1 -> 1.16.0
Date: Wed, 17 Dec 2025 15:02:08 +0000
Message-ID: <470866.c3665753877@nixpkgs.nixlore.dev>
In-Reply-To: <470866@nixpkgs.nixlore.dev>
References: <470866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470866#issuecomment-3665753877
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like they've set up CI to package the release archive with a prebuilt init binary, but it wasn't in time for `v1.16.0`. There also is the option of cross-compiling init ourselves via something similar to https://github.com/containers/libkrun/commit/56ff76bfb53debf3c782cd6c1617a4e53fa9158b
