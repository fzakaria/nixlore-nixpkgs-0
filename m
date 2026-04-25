From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Sat, 25 Apr 2026 15:59:47 +0000
Message-ID: <506700.rc3142205307@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3066482507@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3066482507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3142205307
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

I have finally rebased to `master` and verified that it builds correctly with `strictDeps = true;`. It does not mean that cross compiling works: the formats require running the host binaries. In theory we should guard the schemes with `canExecute`.
