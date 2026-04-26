From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: emojies don't load on v148
Date: Sun, 26 Apr 2026 13:39:01 +0000
Message-ID: <497039.c4322151331@nixpkgs.nixlore.dev>
In-Reply-To: <497039@nixpkgs.nixlore.dev>
References: <497039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497039#issuecomment-4322151331
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue in the past. Setting `fonts.fontconfig.useEmbeddedBitmaps` to `true` resolved the issue for me (see https://discourse.nixos.org/t/firefox-doesnt-render-noto-color-emojis/51202).

The option `fonts.fontconfig.useEmbeddedBitmaps` has been defaulted to true now in #454989 and #513367 so it should no longer be needed to be set manually.
