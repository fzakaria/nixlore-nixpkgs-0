From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 04 Apr 2026 18:52:27 +0000
Message-ID: <506700.c4187576935@nixpkgs.nixlore.dev>
In-Reply-To: <506700@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#issuecomment-4187576935
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this depend on anything in staging, or do you expect it to work fine if I cherry-pick it into a personal copy of nixos-unstable?

Unfortunately it needs the new `buildEnv`, which is only on staging due to the mass rebuild that comes with it. I wasn't able to build this myself – I have been relying on `nix-diff` to compare the new derivations with the old ones!
