From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Tue, 18 Aug 2026 13:08:59 +0000
Message-ID: <550771.c5328616518@nixpkgs.nixlore.dev>
In-Reply-To: <550771@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#issuecomment-5328616518
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 @wariuccio could you guys review and test again, please?
I applied the hardening suggested by @h7x4 and also turned `environment` into a freeform module to set and use a couple of default paths. I don't use the ingestion folder myself, so I can't test, but I think I've set the permissions correctly.
