From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-tui: init at 0.6.0
Date: Sat, 16 Aug 2025 22:02:43 +0000
Message-ID: <434081.c3193931129@nixpkgs.nixlore.dev>
In-Reply-To: <434081@nixpkgs.nixlore.dev>
References: <434081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434081#issuecomment-3193931129
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You might also want to add the `versionCheckHook`
> 
> I don't think this would work with `versionCheckHook`:
> 
> ```
> $ ./result/bin/rad-tui --version
> rad 1.2.1 (29043134a361aa8931cd069a1c72e3d2e8deae97)
> ```

Hm, according to their readme, `--no-forward` should work
