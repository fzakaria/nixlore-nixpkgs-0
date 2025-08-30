From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cups-pdf: funny module system eval error
Date: Sat, 30 Aug 2025 12:01:33 +0000
Message-ID: <438459.c3239218010@nixpkgs.nixlore.dev>
In-Reply-To: <438459@nixpkgs.nixlore.dev>
References: <438459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438459#issuecomment-3239218010
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far i could narrow it down to the `UserUMask` option type, which is a freeformOption.
> Either type used seem to doesn't match the value

Doesn't it match `str`?

https://github.com/NixOS/nixpkgs/blob/f8f76dc024047ea8392a95d4f8ec6aa2eb57cbe8/nixos/modules/services/printing/cups-pdf.nix#L43-L50


EDIT: nvm, I got it.
