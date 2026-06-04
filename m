From: "PedroManse" <PedroManse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Thu, 04 Jun 2026 21:49:30 +0000
Message-ID: <469020.c4626358037@nixpkgs.nixlore.dev>
In-Reply-To: <469020@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#issuecomment-4626358037
X-GitHub-Login: PedroManse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alejo7797 I've _finally_ added the changes you suggested. However I didn't set the `config` attribute inside the submodule because, while trying to build the nix manual, those values where being accessed and they depend on NixOS' `config` leading to an impure build.

Anyway, thank you very much for the review! If there are any other observations please do tell me.
