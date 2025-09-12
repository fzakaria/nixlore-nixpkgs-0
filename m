From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abra: init at 0.11.0-beta
Date: Fri, 12 Sep 2025 16:16:08 +0000
Message-ID: <441439.c3285911233@nixpkgs.nixlore.dev>
In-Reply-To: <441439@nixpkgs.nixlore.dev>
References: <441439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441439#issuecomment-3285911233
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw its not necessary for this pull request but have you tried simple
```nix
passthrough.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
```
Nix-update (-script) should support gitea by default https://github.com/Mic92/nix-update
