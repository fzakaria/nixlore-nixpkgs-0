From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: split (only) man output
Date: Mon, 09 Feb 2026 18:34:11 +0000
Message-ID: <488708.c3873291180@nixpkgs.nixlore.dev>
In-Reply-To: <488708@nixpkgs.nixlore.dev>
References: <488708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488708#issuecomment-3873291180
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 28K     result/share/man/

I'm not convinced that such splits are worth it.  You add extra directories (inodes), extra binary cache entries, etc.  In exchange you save basically nothing.  But no strong opinion (i.e. I don't _really_ care for this nit).
