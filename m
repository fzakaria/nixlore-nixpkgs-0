From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `hardeningDisable` environment variable does nothing
Date: Thu, 29 Oct 2020 22:53:50 +0000
Message-ID: <101979.c719069117@nixpkgs.nixlore.dev>
In-Reply-To: <101979@nixpkgs.nixlore.dev>
References: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979#issuecomment-719069117
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs make this pretty explicit https://nixos.org/manual/nixpkgs/stable/#sec-hardening-in-nixpkgs

> There are flags available to harden packages at compile or link-time. These can be toggled using the stdenv.mkDerivation parameters hardeningDisable and hardeningEnable.
