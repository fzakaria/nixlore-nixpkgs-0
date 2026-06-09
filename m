From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/corepack_26
Date: Tue, 09 Jun 2026 19:25:20 +0000
Message-ID: <529987.c4663274329@nixpkgs.nixlore.dev>
In-Reply-To: <529987@nixpkgs.nixlore.dev>
References: <529987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529987#issuecomment-4663274329
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you actually mean NixOS module, or did you mean a nixpkgs entry? If the latter, it's already available using `corepack.override { nodejs-slim = pkgs.nodejs-slim_26; }`
