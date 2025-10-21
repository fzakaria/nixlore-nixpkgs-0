From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.optimise: cleanups
Date: Tue, 21 Oct 2025 15:46:40 +0000
Message-ID: <453638.c3427350241@nixpkgs.nixlore.dev>
In-Reply-To: <453638@nixpkgs.nixlore.dev>
References: <453638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453638#issuecomment-3427350241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One way to represent this unambigously is to have `nix.optimise.mode` of type `enum [null "sync" "async"]`.
> Maybe all the async options should be moved into `nix.optimise.async` for clarity?

I don't think we should encourage setting `auto-optimise-store` at all, as it makes every nix operation rather slow and I am afraid that people are not aware about it.
Also having this nested under async is not that useful if async is the only option available.
