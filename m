From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/continuwuity: no way to use `DynamicUser`
Date: Mon, 21 Jul 2025 19:29:34 +0000
Message-ID: <427025.c3098119019@nixpkgs.nixlore.dev>
In-Reply-To: <427025@nixpkgs.nixlore.dev>
References: <427025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427025#issuecomment-3098119019
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to actually [get around that restriction](https://github.com/sodiboo/system/commit/d2a0c2625a11888a933645ca81527abbac9e7580) by using [`systemd-socket-proxyd`](https://github.com/sodiboo/system/blob/f35a84ec5437267afd80cc58b4cb41daec1c7201/core/systemd-socket-proxyd.mod.nix). the "correct" solution would be for continuwuity to support socket activation; but this little-known utility does allow emulating socket activation.
