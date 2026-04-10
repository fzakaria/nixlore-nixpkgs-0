From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive.withPackages: use new buildEnv (finalAttrs: ...), init texliveFullWithDocs
Date: Fri, 10 Apr 2026 19:56:25 +0000
Message-ID: <506700.rc3066468487@nixpkgs.nixlore.dev>
In-Reply-To: <506700.rc3053135009@nixpkgs.nixlore.dev>
References: <506700@nixpkgs.nixlore.dev> <506700.rc3053135009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506700#discussion_r3066468487
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix

> It is totally fine to postpone the restructuring and leave the `lib.fix` as is.

Yeah, as I mentioned in the other comment, `buildTeXEnv` shouldn't really be exposed as a function. That was a crutch to compensate for the lack of `finalAttrs`, and to make `texlive.combine` work. Once `texlive.combine` is out of the way we can (and really should) refactor.
