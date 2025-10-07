From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kernel: fix clang builds
Date: Tue, 07 Oct 2025 14:46:09 +0000
Message-ID: <449516.c3377242141@nixpkgs.nixlore.dev>
In-Reply-To: <449516@nixpkgs.nixlore.dev>
References: <449516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449516#issuecomment-3377242141
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite unhappy with having HOSTCC gcc and CC clang. this builds all the different hosttools that are also used to parse some of the CC outputs, and especially with efforts in cross language LTO from the RfL team I would really like to use the same family for both
