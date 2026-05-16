From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {coq,rocq}Packages.mk{Coq,Rocq}Derivation: move env variables into env for structuredAttrs
Date: Sat, 16 May 2026 21:20:05 +0000
Message-ID: <492142.c4468166713@nixpkgs.nixlore.dev>
In-Reply-To: <492142@nixpkgs.nixlore.dev>
References: <492142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492142#issuecomment-4468166713
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty much the only package set in nixpkgs that still has env variables outside of env so I would like to move ahead on this at some point - I have provided a likely solution for downstream and I don't like this issue lingering any more than necessary.

@proux01 Any thoughts on this and/or the PR I opened on the toolbox?
