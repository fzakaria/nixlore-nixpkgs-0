From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: fix build failure with -D_FORTIFY_SOURCE
Date: Sat, 24 Jan 2026 09:12:08 +0000
Message-ID: <483019.c3794279236@nixpkgs.nixlore.dev>
In-Reply-To: <483019@nixpkgs.nixlore.dev>
References: <483019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483019#issuecomment-3794279236
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ❌ 2 packages failed to build:
> 
> I believe those errors are coming from or-tools trying to "pip install".

I checked that librelane would build again with the fixes here and the [or-tools fixes](https://github.com/NixOS/nixpkgs/pull/483150).
