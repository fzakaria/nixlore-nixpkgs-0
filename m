From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inetutils: 2.6 -> 2.7, apply patches for CVE-2026-24061
Date: Sat, 07 Feb 2026 11:32:41 +0000
Message-ID: <482476.c3864344306@nixpkgs.nixlore.dev>
In-Reply-To: <482476@nixpkgs.nixlore.dev>
References: <482476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482476#issuecomment-3864344306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be in the vendored gnulib version, in particular.
