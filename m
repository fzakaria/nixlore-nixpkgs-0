From: "Golbinex" <Golbinex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] devede: make various improvements to the derivation
Date: Sun, 24 May 2026 17:07:54 +0000
Message-ID: <521088.c4529431253@nixpkgs.nixlore.dev>
In-Reply-To: <521088@nixpkgs.nixlore.dev>
References: <521088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521088#issuecomment-4529431253
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters test if spumux works with LiberationSans to avoid using unfree `corefonts`
```
substituteInPlace src/devedeng/subtitles_mux.py \
          --replace-fail arial ${liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf
```
