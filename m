From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anydesk: fix broken updateScript, fix multi-arch hash update, update 8.0.2 -> 8.0.3
Date: Wed, 24 Jun 2026 15:28:24 +0000
Message-ID: <518524.c4790918611@nixpkgs.nixlore.dev>
In-Reply-To: <518524@nixpkgs.nixlore.dev>
References: <518524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518524#issuecomment-4790918611
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FraioVeio : I reviewed the update script and it is clean! Nice job.

- I expect you didn't want to write a `pkgs.writeShellScript` such that its not bound to the `nixpkgs` when using it. I think its good.
- Can you also update with the script the pin directly  in this PR,_ because the current anydesk derivation does not download on `master`.

@SuperSandro2000 Could we merge this afterwards, that would be great
