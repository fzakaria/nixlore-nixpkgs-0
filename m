From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaultwarden: requires updated KDF config
Date: Wed, 26 Nov 2025 05:18:18 +0000
Message-ID: <465151.c3579210291@nixpkgs.nixlore.dev>
In-Reply-To: <465151@nixpkgs.nixlore.dev>
References: <465151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465151#issuecomment-3579210291
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, turned out to be a config error on my side regarding the reverse proxy. The KDF error is just [a generic error when the client cannot access some routes](https://github.com/bitwarden/clients/issues/15121#issuecomment-2964587772). Apologies for the noise.
