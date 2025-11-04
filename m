From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.gnupg: doesn't add pinentry-qt to environment.systemPackages
Date: Tue, 04 Nov 2025 11:52:54 +0000
Message-ID: <455719.c3485603355@nixpkgs.nixlore.dev>
In-Reply-To: <455719@nixpkgs.nixlore.dev>
References: <455719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455719#issuecomment-3485603355
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you think pinentry not being installed system-wide is a problem? You don't start it manually, so it doesn't need to be in the PATH.

`programs.gnupg-agent.pinentryPackage` sets `pinentry-program` in /etc/gnupg/gpg-agent.conf, which is all it needs, AFAIK.
