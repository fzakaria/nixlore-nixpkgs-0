From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Wed, 27 May 2026 16:25:19 +0000
Message-ID: <501051.c4556474308@nixpkgs.nixlore.dev>
In-Reply-To: <501051@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#issuecomment-4556474308
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks ! It works for me :smile: 

I have 2 suggestions:
1. Add a `environmentFile` option to easily inject secrets via sops. For some reason when using `_FILE` vars, Yamtrack tries to access the secret parent folder and fails.
2. Maybe `bindsTo` all units to the target to make it easy to restart all ?
