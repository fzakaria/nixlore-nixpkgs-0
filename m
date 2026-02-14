From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sat, 14 Feb 2026 03:34:37 +0000
Message-ID: <463615.c3900644698@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3900644698
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@BerriJ](https://github.com/BerriJ) have you tried the solution I posted above for at least getting them to work in your local installation? I don't use teams-for-linux or Brave, but I imagine it's the same solution. I installed `noto-fonts-cjk-sans` and `noto-fonts-cjk-serif` and then added the `fonts.fontconfig.enable = true` option to my configuration. I have not had any issues since.
> > I incorrectly assumed this was an intended change to how Chrome would be maintained moving forward that simply wasn't documented; that's why I closed this. I apologize for that!
> 
> Yes the workaround fixes the issue :) Thank you for that. But I think we should not need to fix that in our NixOS configuration. I'm not sure if only nixos is affected so we have to adjust the derivations of chrome, brave etc. or if this is a mor general bug that has to fixed upstream.

Electron seems to be affected too. This broke for me in vscode at the same time, as I mentioned in https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3691665333 . I would find fixing this in chrome-the-browser only a bit unsatisfactory, but obviously better than not fixing it.
