From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libpng: Chunk smuggling in push-mode APNG parser via unconsumed chunk body
Date: Thu, 11 Jun 2026 04:51:54 +0000
Message-ID: <528286.c4677289291@nixpkgs.nixlore.dev>
In-Reply-To: <528286@nixpkgs.nixlore.dev>
References: <528286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528286#issuecomment-4677289291
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's supposed to be in the APNG patch.  Because in versions before 1.8 it will (apparently) remain split away from the official libpng.  I was trusting https://www.openwall.com/lists/oss-security/2026/05/15/21 for the information that updating the patch fixes this CVE; I haven't verified it myself.
