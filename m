From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: emojies don't load on v148
Date: Fri, 27 Mar 2026 21:17:37 +0000
Message-ID: <497039.c4145328907@nixpkgs.nixlore.dev>
In-Reply-To: <497039@nixpkgs.nixlore.dev>
References: <497039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497039#issuecomment-4145328907
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ecotechie can you please check if `~/.config/fontconfig/fonts.conf` exists on your system? If it does, can you rename/delete it, then set `fonts.fontconfig.useEmbeddedBitmaps` back to `false`, rebuild, restart Firefox/LibreWolf & check whether the emojis are visible? I've also encountered this issue & I found that local fontconfig to be the culprit.

(That file can get generated if you've applied changes in KDE Setings -> Text & Fonts)
