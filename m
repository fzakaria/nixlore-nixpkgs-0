From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [measurement] disable nix in nixos tests
Date: Mon, 04 May 2026 21:44:31 +0000
Message-ID: <516645.c4374698113@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645#issuecomment-4374698113
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The vast majority of NixOS tests shouldn't need Nix. I could even see us switching the default for external usage too, but it is better to start with just this first.
