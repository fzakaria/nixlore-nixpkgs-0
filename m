From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 10 Apr 2026 20:13:17 +0000
Message-ID: <506700.rc3066539745@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3066482507@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3066482507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3066539745
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

After reading the documentation, it should work. Inputs were already split properly. It's not clear to me that cross compilation actually works, because I have never understood if formats are actually portable or not, but it should be set up that way.

I cannot build staging to verify `strictDeps = true`, but the new `buildEnv` has reached staging-next, there's a chance I can rebase the PR to master soon.
