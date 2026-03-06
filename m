From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: emojies don't load on v148
Date: Fri, 06 Mar 2026 06:13:19 +0000
Message-ID: <497039.c4009823817@nixpkgs.nixlore.dev>
In-Reply-To: <497039@nixpkgs.nixlore.dev>
References: <497039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497039#issuecomment-4009823817
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue in the past. Setting `fonts.fontconfig.useEmbeddedBitmaps` to `true` resolved the issue for me (see https://discourse.nixos.org/t/firefox-doesnt-render-noto-color-emojis/51202).
