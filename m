From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: add password file option to webui
Date: Wed, 25 Mar 2026 13:48:50 +0000
Message-ID: <501463.c4126765494@nixpkgs.nixlore.dev>
In-Reply-To: <501463@nixpkgs.nixlore.dev>
References: <501463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501463#issuecomment-4126765494
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just searched a bit more about how to use python scripts in nix. It seems to me like `writePython3` is a better fit than adding a python shebang. Take a look here: https://wiki.nixos.org/wiki/Nix-writers#Python3.
