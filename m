From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable rubberband filter
Date: Sun, 29 Nov 2026 01:00:48 +0000
Message-ID: <582261.c7248500503@nixpkgs.nixlore.dev>
In-Reply-To: <582261@nixpkgs.nixlore.dev>
References: <582261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582261#issuecomment-7248500503
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any chance we could use `rubberband.override { enableJri = false; }` here instead? I try to keep non-source packages on my system to a minimum and now I'm suddenly depending on `temurin-bin` via this dependency chain.
