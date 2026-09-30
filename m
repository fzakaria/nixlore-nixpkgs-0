From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 3.2.2 -> 3.2.4
Date: Wed, 30 Sep 2026 10:34:34 +0000
Message-ID: <567983.c5909472727@nixpkgs.nixlore.dev>
In-Reply-To: <567983@nixpkgs.nixlore.dev>
References: <567983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567983#issuecomment-5909472727
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why but the latest run of the update script failed? [nixpkgs-update-logs.nixos.org/immich/2026-09-28.log](https://nixpkgs-update-logs.nixos.org/immich/2026-09-28.log)

@Scrumplex afaik it never worked. The bot doesn't know how to deal with this package by default and we don't have `passthru.updateScript` set to anything. Setting `passthru.updateScript = nix-update-script { };` would probably fix the issue.
