From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: remove `noto-sans` font workaround
Date: Fri, 27 Feb 2026 11:44:01 +0000
Message-ID: <494721.c3972491963@nixpkgs.nixlore.dev>
In-Reply-To: <494721@nixpkgs.nixlore.dev>
References: <494721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494721#issuecomment-3972491963
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the glob `"NotoSansArabic["*.[ot]tf` only finds `NotoSansArabic[wdth,wght].ttf` which only contains the `Noto Sans Arabic` family. Not sure if the other Arabic fonts were intended to be included.
