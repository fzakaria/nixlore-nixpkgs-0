From: "oxcl" <oxcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Thu, 07 May 2026 08:47:53 +0000
Message-ID: <498572.c4395589702@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4395589702
X-GitHub-Login: oxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hello. I created this nix flake which unwraps the .deb file from helium and packages it for nix that way instead of compiling from source because I didn't want to bother with cachix. until this is merged you can use this flake:
[https://github.com/oxcl/nix-flake-helium-browser](https://github.com/oxcl/nix-flake-helium-browser)

it has NixOS and Home-Manager modules and supports policies and cli flags.
