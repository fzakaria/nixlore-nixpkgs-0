From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: XDG mime type is not set up automatically
Date: Tue, 15 Sep 2026 23:31:31 +0000
Message-ID: <563726.c5689588741@nixpkgs.nixlore.dev>
In-Reply-To: <563726@nixpkgs.nixlore.dev>
References: <563726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563726#issuecomment-5689588741
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a local clone. It looks like `nixosConfigurations.laptop.config.home-manager.users.dastarruer.xdg.mimeApps.enable` is `false`, so it makes sense that doing stuff in `xdg.mimeApps` wouldn't have any effect.
