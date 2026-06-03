From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/boot: system no longer boots with systemd stage 1
Date: Wed, 03 Jun 2026 12:59:34 +0000
Message-ID: <527478.c4612551651@nixpkgs.nixlore.dev>
In-Reply-To: <527478@nixpkgs.nixlore.dev>
References: <527478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527478#issuecomment-4612551651
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other good solutions for this setup with systemd stage 1, that would maybe avoid the `cryptkey` partition altogether?

Yes, upstreaming: https://github.com/NixOS/nixpkgs/pull/525118#issuecomment-4570882980. And using systemd.package to carry such patch locally until it landed.
