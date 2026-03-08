From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow local networking when using iserv-proxy
Date: Sun, 08 Mar 2026 03:33:28 +0000
Message-ID: <497113.c4018122394@nixpkgs.nixlore.dev>
In-Reply-To: <497113@nixpkgs.nixlore.dev>
References: <497113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497113#issuecomment-4018122394
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you actually make __darwinEnableLocalNetworking a proper argument to generic builder?

Done, I think.

>  This would allow us to port the relevant parts of configuration-darwin to overrideCabal and avoid the pitfalls of mixing overrideAttrs and overrideCabal all together.

Better to do that after https://github.com/NixOS/nixpkgs/pull/493203
