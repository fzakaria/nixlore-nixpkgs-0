From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpvScripts.uosc: no fonts on Darwin
Date: Sun, 23 Nov 2025 14:21:54 +0000
Message-ID: <464174.c3568010585@nixpkgs.nixlore.dev>
In-Reply-To: <464174@nixpkgs.nixlore.dev>
References: <464174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464174#issuecomment-3568010585
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work when you use `--osd-font-provider=fontconfig`?

As far as I can tell, we build mpv without CoreText support, so it shouldn't make any difference. Otherwise I have no clue why the `FONTCONFIG_FILE` approach would not work on macOS.
