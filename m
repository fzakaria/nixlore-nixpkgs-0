From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freebsd: don't assume packages will build for platforms other than freebsd by default
Date: Wed, 09 Sep 2026 05:32:50 +0000
Message-ID: <555850.c5596342715@nixpkgs.nixlore.dev>
In-Reply-To: <555850@nixpkgs.nixlore.dev>
References: <555850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555850#issuecomment-5596342715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... this didn't work out as expected.  It added new jobs instead of removing some:
https://hydra.nixos.org/eval/1828975?filter=freebsd.#tabs-new
