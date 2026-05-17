From: "lvanasse" <lvanasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sun, 17 May 2026 16:02:47 +0000
Message-ID: <478786.c4471306632@nixpkgs.nixlore.dev>
In-Reply-To: <478786@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#issuecomment-4471306632
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-vet complains:
> 
> > building '/nix/store/bp3wh55fx8n3gqa0qgalrmm2nbjl5vd6-nixpkgs-vet.drv'...
> > 
> > * Attribute `pkgs.tracecompass` is a new package with `strictDeps` unset or set to `false`.
> >   Please enable `strictDeps = true;` in pkgs/by-name/tr/tracecompass/package.nix.
> >   (NPV-164)
> > * Attribute `pkgs.tracecompass` is a new package with `__structuredAttrs` unset or set to `false`.
> >   Please enable `__structuredAttrs = true;` in pkgs/by-name/tr/tracecompass/package.nix.
> >   (NPV-166)
> >   This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
> 
> @lvanasse: Can you fix please?

Hi @bjornfor, thanks for taking the time to review. I'm sorry for the delay, my email notification config was wrong. I'll fix this right away and merge it :).
