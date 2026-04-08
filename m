From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Wed, 08 Apr 2026 17:42:11 +0000
Message-ID: <506700.rc3053135009@nixpkgs.nixlore.dev>
In-Reply-To: <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.patch.def81ecac497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3053135009
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

We can structure `buildTexEnv` with `lib.extendMkDerivation` as well (specifying `{ constructDrv = buildEnv; }`), as `buildEnv` now takes `finalAttrs`.

This could be done in a separate commit/PR, but it is probably worth to restructure here so than the arguments can be better handled.
