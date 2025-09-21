From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: fix building without OpenCL and hardware rendering support
Date: Sun, 21 Sep 2025 12:16:44 +0000
Message-ID: <444749.c3315958461@nixpkgs.nixlore.dev>
In-Reply-To: <444749@nixpkgs.nixlore.dev>
References: <444749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444749#issuecomment-3315958461
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian apparently has clang for ppc64el:
https://packages.debian.org/forky/clang
(19 by default, but also binaries for 20 and 21, though not 22 for ppc*)
