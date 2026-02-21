From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl/mirrors: remove funet.fi from KDE mirror list
Date: Sat, 21 Feb 2026 20:32:27 +0000
Message-ID: <492854.c3939404959@nixpkgs.nixlore.dev>
In-Reply-To: <492854@nixpkgs.nixlore.dev>
References: <492854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492854#issuecomment-3939404959
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait.. I chatted with KDE people and realize that I misunderstood how https://download.kde.org/ls-lR.mirrorlist works. mirros can get excluded because they haven't sync recently.

However, I can confirm https://ftp.funet.fi/pub/mirrors/ftp.kde.org/pub/kde/stable/krita/5.2.14/krita-5.2.14.tar.gz is still corrupted in some way. The file size is too large (509MB vs. 267MB from official mirror).
