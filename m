From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/videoDrivers: displaylink regression due to knownVideoDriverPackages
Date: Thu, 19 Feb 2026 02:48:03 +0000
Message-ID: <491861.c3924373760@nixpkgs.nixlore.dev>
In-Reply-To: <491861@nixpkgs.nixlore.dev>
References: <491861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491861#issuecomment-3924373760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not the maintainer but I forward you. cc @Stebalien 

Try adding displaylink to ``services.xserver.drivers``.

@Stebalien kinda a bummer that this option is hidden.
