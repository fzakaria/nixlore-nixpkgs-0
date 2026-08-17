From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Mon, 17 Aug 2026 19:24:39 +0000
Message-ID: <551916.c5319226086@nixpkgs.nixlore.dev>
In-Reply-To: <551916@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#issuecomment-5319226086
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I have applied your diff and added you as co-author. I also made sure this didn't break the update script and `substitudeInPlace` in `postFixup`.

But, I see this made an happy little accident with `dwproton`, I didn't know we had other proton version in nixpkgs, I will fix this shortly.
