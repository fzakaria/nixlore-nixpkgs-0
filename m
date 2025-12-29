From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.passfail2: 0.3.0-unstable-2024-10-17 -> 0.3.0
Date: Mon, 29 Dec 2025 19:47:34 +0000
Message-ID: <470351.rc2651652928@nixpkgs.nixlore.dev>
In-Reply-To: <470351.patch.48760d4fc705@nixpkgs.nixlore.dev>
References: <470351@nixpkgs.nixlore.dev> <470351.patch.48760d4fc705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470351#discussion_r2651652928
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/addons/passfail2/default.nix b/pkgs/by-name/an/anki/addons/passfail2/default.nix

Using this should prevent the bot from creating new PRs and we can close this, right?

```nix
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
