From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: fix build by reviving prebuilt Firefox 140 ESR
Date: Thu, 15 Oct 2026 09:42:10 +0000
Message-ID: <572466.c6189144791@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466#issuecomment-6189144791
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was aware and considered both before choosing this MR.

I think I slightly prefer -bin for this "single-use" case.  The builds are relatively expensive for the infra, and we have many firefox (and thunderbird) variants+forks, times the number of platforms times NixOS variants (two now, three soon for a while).
