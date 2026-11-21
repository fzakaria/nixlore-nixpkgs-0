From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libftdi1: fix build with swig 4.5
Date: Sat, 21 Nov 2026 05:13:21 +0000
Message-ID: <591048.c7057762217@nixpkgs.nixlore.dev>
In-Reply-To: <591048@nixpkgs.nixlore.dev>
References: <591048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591048#issuecomment-7057762217
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: the patch is static, so `fetchurl` would suffice but `fetchpatch` is fine as well.
