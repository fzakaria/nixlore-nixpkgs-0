From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 21:26:43 +0000
Message-ID: <536109.c4821864700@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4821864700
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't current approach in nixpkgs to use `extendMkDerivation` and expose only `override` and `overrideAttrs` (i.e. there shouldn't be `overrideAppImage`, instead `overrideAttrs` should override both derivation and appImage attrs)?
I'm not sure though, best to ask some maintainers.
