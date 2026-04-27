From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-evaluator: init at 1.7.7
Date: Mon, 27 Apr 2026 08:35:57 +0000
Message-ID: <507555.c4325439033@nixpkgs.nixlore.dev>
In-Reply-To: <507555@nixpkgs.nixlore.dev>
References: <507555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507555#issuecomment-4325439033
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you're failing CI on:
> 
> > * Attribute `pkgs.jpmml-evaluator` is a new package with `strictDeps` unset or set to `false`.
> >   Please enable `strictDeps = true;` in pkgs/by-name/jp/jpmml-evaluator/package.nix.
> >   (NPV-164)
> > * Attribute `pkgs.jpmml-evaluator` is a new package with `__structuredAttrs` unset or set to `false`.
> >   Please enable `__structuredAttrs = true;` in pkgs/by-name/jp/jpmml-evaluator/package.nix.
> >   (NPV-166)
> 
> see [166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) and [164](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164) :)

thanks! done!
