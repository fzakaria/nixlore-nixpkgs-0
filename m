From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Mon, 17 Aug 2026 15:14:31 +0000
Message-ID: <553241.c5317272076@nixpkgs.nixlore.dev>
In-Reply-To: <553241@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#issuecomment-5317272076
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To everything? I wasn't sure if they would only appreciate some of the leaf nodes
> 
> to applicable leaf packages
> 
> btw there's no need to set `strictDeps` on `buildDunePackage`, they are already set in build support file

I've added them to the vscode extension and the big ocaml package. Would it be worth also adding to drom? It was something that I used while developing all this, but wasn't actually needed in the final package. Also, removed the `strictDeps`
