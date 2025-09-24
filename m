From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.05] curlFull: fix CVE-2025-10148 patch
Date: Wed, 24 Sep 2025 06:26:33 +0000
Message-ID: <444299.c3326728390@nixpkgs.nixlore.dev>
In-Reply-To: <444299@nixpkgs.nixlore.dev>
References: <444299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444299#issuecomment-3326728390
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't change `curlFull` build anymore; we got that in nixos-25.05 already (conditionally, via ea701775c36640715).  And for other curl variants the affected part of code isn't compiled, which is why it passed.
