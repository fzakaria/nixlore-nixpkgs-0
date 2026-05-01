From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Fri, 01 May 2026 13:49:07 +0000
Message-ID: <485564.c4359587584@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-4359587584
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not possible to use `override` @eljamm. It is also not possible to do `callPackage ../../` inside pkgs/by-name.

This `pkgs.path` atrocity I pushed is the only fix to avoid a top level `libreoffice-collabora-coda` derivation.

I suggest going with the top level libreoffice-collabora-coda. also cc @imincik
