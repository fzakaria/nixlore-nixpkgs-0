From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Fri, 13 Feb 2026 16:01:22 +0000
Message-ID: <463615.c3897977269@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3897977269
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BerriJ have you tried the solution I posted above for at least getting them to work in your local installation? I don't use teams-for-linux or Brave, but I imagine it's the same solution. I installed `noto-fonts-cjk-sans` and `noto-fonts-cjk-serif` and then added the `fonts.fontconfig.enable = true` option to my configuration. I have not had any issues since.

I incorrectly assumed this was an intended change to how Chrome would be maintained moving forward that simply wasn't documented; that's why I closed this. I apologize for that!
