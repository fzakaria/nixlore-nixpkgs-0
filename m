From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: allow `override` and `overrideAppImage`
Date: Sat, 27 Jun 2026 21:32:47 +0000
Message-ID: <536109.c4821929902@nixpkgs.nixlore.dev>
In-Reply-To: <536109@nixpkgs.nixlore.dev>
References: <536109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536109#issuecomment-4821929902
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't current approach in nixpkgs to use `extendMkDerivation` and expose only `override` and `overrideAttrs` (i.e. there shouldn't be `overrideAppImage`, instead `overrideAttrs` should override both derivation and appImage attrs)?

afaik no? at least i have not heard of disallowing adding other `override*` functions and there is `overridePythonAttrs` for python scope and loads of other exapmles

and if we want to use extendMkDerivation, i think the change has to be done on the build fhs env side
