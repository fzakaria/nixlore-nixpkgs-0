From: "bphenriques" <bphenriques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 18 Aug 2026 16:56:27 +0000
Message-ID: <547607.c5331414515@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5331414515
X-GitHub-Login: bphenriques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only functionality broken is screenscrapper. For clarity, I prefer @06kellyjac 's suggestion as it is explicit and the error message would make the issue and the resolution clear. It is up to the user to decide to create their own dev account or reuse the credentials from the official container image. I opted to reuse the container's credentials and inject using `sops-nix` + `environmentFile` (to avoid world readable)
