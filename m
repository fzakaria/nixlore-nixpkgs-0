From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termcap: fix build with gcc15
Date: Mon, 12 Jan 2026 07:35:37 +0000
Message-ID: <478354.c3737226441@nixpkgs.nixlore.dev>
In-Reply-To: <478354@nixpkgs.nixlore.dev>
References: <478354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478354#issuecomment-3737226441
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package is indeed patchable so I suppose #479265 is better but I'm not very sure about vendoring a patch.

I was patching this too at first, but perhaps changing the language standard is better because it's more resilient to future changes. Some distros [like fedora](https://src.fedoraproject.org/rpms/mingw-termcap/c/94235609e22d929a7e3a860b607b671385277985?branch=rawhide) are doing this.
