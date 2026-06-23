From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stremio-linux-shell: needs mpv to run
Date: Tue, 23 Jun 2026 19:28:39 +0000
Message-ID: <518706.c4782726781@nixpkgs.nixlore.dev>
In-Reply-To: <518706@nixpkgs.nixlore.dev>
References: <518706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518706#issuecomment-4782726781
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed with https://github.com/NixOS/nixpkgs/pull/534711. stremio-linux-shell was rewritten using webkitgtk in version 1.0.0-beta.14 and I haven't encountered this issue with that version yet. Still, please let me know if you encounter it again with that version because I might have just missed it given how flaky this issue is.
