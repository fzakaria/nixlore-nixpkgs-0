From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Tue, 26 May 2026 00:17:31 +0000
Message-ID: <523427.c4538338159@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4538338159
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kalkaro try `programs.steam.gamescopeSession.enable = false;` + launching steam through the terminal without any flags (`steam`)
