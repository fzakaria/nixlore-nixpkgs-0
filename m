From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea services should have RuntimeDirectoryPreserve=False by default
Date: Wed, 01 Apr 2026 19:05:37 +0000
Message-ID: <505771.c4172356528@nixpkgs.nixlore.dev>
In-Reply-To: <505771@nixpkgs.nixlore.dev>
References: <505771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505771#issuecomment-4172356528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's set to true because the various kea services share the same runtime directory.
