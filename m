From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: Adding a swatch group breaks the palette docker (Krita 6.0.0)
Date: Sun, 26 Apr 2026 21:49:19 +0000
Message-ID: <511894.c4323078001@nixpkgs.nixlore.dev>
In-Reply-To: <511894@nixpkgs.nixlore.dev>
References: <511894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511894#issuecomment-4323078001
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked krita developer and they said you need to "backup and delete the resources database. The appimages from master have foreign keys constraint enabled". Sorry I don't use KDE I don't know exactly what they mean.

Anyway, I think I managed to observe some behavior difference between official 6.0 version krita appimage (which is on qt 6.8) and krita-6.1.0-prealpha-1bc5daf47f-x86_64.AppImage (which is on qt 6.11) so I believe this is a qt bug. In 6.11 version it's not exactly broken in the same way you described but it's visually gliching for me (I cannot scroll down the palette list), let me leave a comment in the KDE ticket
