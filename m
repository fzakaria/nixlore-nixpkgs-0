From: "Lokito23" <Lokito23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.dolphin: crashes upon trying to access a samba shared folder
Date: Mon, 27 Oct 2025 08:16:27 +0000
Message-ID: <448208.c3450004168@nixpkgs.nixlore.dev>
In-Reply-To: <448208@nixpkgs.nixlore.dev>
References: <448208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448208#issuecomment-3450004168
X-GitHub-Login: Lokito23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this was how it was working before the Plasma 6.5 update, but specifying a folder within the share circumvents this issue now. (AKA, instead of `smb://<IP/Hostname>`, using `smb://<IP/Hostname>/<Folder inside share>` works)

It parallels the bug you've mentioned, so it seems to be a regression of said bug.
