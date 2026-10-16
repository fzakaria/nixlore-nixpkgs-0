From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: do not put both static and shared libdir in `zlib.pc`
Date: Fri, 16 Oct 2026 05:22:38 +0000
Message-ID: <574432.c6208710522@nixpkgs.nixlore.dev>
In-Reply-To: <574432@nixpkgs.nixlore.dev>
References: <574432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574432#issuecomment-6208710522
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much experience with static stuff, but my long-term view is that they should be separate builds (say, parameter of the derivation defaulted by `stdenv.hostPlatform.isStatic`), because you tend to need a different `.pc` file because the libdir differs, etc.
