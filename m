From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Tue, 12 May 2026 18:49:46 +0000
Message-ID: <518769.c4433710661@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-4433710661
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the output of `printf '%s/.local/share/applications/:%s:\0' "$HOME" "$XDG_DATA_DIRS" | while IFS=: read -d: -r dir; do find $dir -name anytype.desktop -exec ls -l {} \; ; done`? Pretty sure we still ship the desktop file as part of the package.
