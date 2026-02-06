From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentrack: fix desktop icon & window title
Date: Fri, 06 Feb 2026 15:18:30 +0000
Message-ID: <486900.c3861014973@nixpkgs.nixlore.dev>
In-Reply-To: <486900@nixpkgs.nixlore.dev>
References: <486900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486900#issuecomment-3861014973
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this doesn't sound right. The wrapper already prefixes `XDG_DATA_DIRS` with `$out/share`

ah good catch, i forgot about that. But I still can't reproduce your warning. Do you get the same warning for `pkgs.jellyfin-desktop`? https://github.com/jellyfin/jellyfin-desktop/blob/146c0651bbd51a29d9d16e21457171e3fece373c/src/main.cpp#L445-L456

Thanks for the help finding the best solution to this by the way :slightly_smiling_face:
