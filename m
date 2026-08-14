From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Fri, 14 Aug 2026 23:26:00 +0000
Message-ID: <552415.c5299144267@nixpkgs.nixlore.dev>
In-Reply-To: <552415@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#issuecomment-5299144267
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In v0.4.0, Vellum now generates man pages during the Cargo build but they need to be installed explicitly by the Nix package. Could you add `installShellFiles` to the arguments and `nativeBuildInputs` then install the generated pages in `postInstall`?
> 
> ```nix
> manDir=$(find target -type d -path '*/build/vellum-*/out/man' -print -quit)
> installManPage "$manDir"/*.1
> ```

done!!! :3c
