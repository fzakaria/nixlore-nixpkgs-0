From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-gyre, tex-gyre-math: use installFonts hook
Date: Mon, 09 Nov 2026 12:48:42 +0000
Message-ID: <519004.c6740448574@nixpkgs.nixlore.dev>
In-Reply-To: <519004@nixpkgs.nixlore.dev>
References: <519004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519004#issuecomment-6740448574
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Malix-Labs The reason why the hash didn't change is, because the package hash stayed the same. `tex-gyre` since of https://github.com/NixOS/nixpkgs/pull/580699 as it no longer requires you to specify the hash so it is now showing the hash has changed, `tex-gyre-math` has stayed the exact same because it outputs the same.
