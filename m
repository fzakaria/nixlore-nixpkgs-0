From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: does not recognize unit files in `/usr/lib`
Date: Mon, 18 Aug 2025 06:16:09 +0000
Message-ID: <434588.c3195269112@nixpkgs.nixlore.dev>
In-Reply-To: <434588@nixpkgs.nixlore.dev>
References: <434588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434588#issuecomment-3195269112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ElvishJerricco

The patch is pretty droppable (the `nix-env` behaviour it tries to achieve is weird, inconsistent with NixOS, will be broken in many cases, and the removed directories are harmless for NixOS anyway). A PR to remove it would be welcome, I think.
