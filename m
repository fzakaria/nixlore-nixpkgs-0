From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix eval cycle when doCheck is enabled for cross
Date: Mon, 02 Feb 2026 17:43:13 +0000
Message-ID: <485817.c3836713053@nixpkgs.nixlore.dev>
In-Reply-To: <485817@nixpkgs.nixlore.dev>
References: <485817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485817#issuecomment-3836713053
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we can just doCheck = buildPlatform == hostPlatform or so?

Oh right. I originally took this from my `configuration-cross.nix` so forgot to adapt.
Fixed now I think.
