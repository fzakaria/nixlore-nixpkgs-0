From: "pjrm" <pjrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sure: init nixos module
Date: Fri, 23 Oct 2026 07:32:04 +0000
Message-ID: <532586.c6359873190@nixpkgs.nixlore.dev>
In-Reply-To: <532586@nixpkgs.nixlore.dev>
References: <532586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532586#issuecomment-6359873190
X-GitHub-Login: pjrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I opted to update the package in a separate PR at #576301 since it already _is_ in nixpkgs. But I suppose we can merge those together if that's preferred.
> > This PR here is simply for the nixos module itself. @pjrm will hopefully accommodate for the commit changes requested.
> > Regarding "most recent available tag": I was under the impression that nixpkgs didn't want pre-releases. Hence why I took the [latest](https://github.com/we-promise/sure/releases/latest) (in this case `v0.7.5-hotfix.2`) release instead.
>
> Sorry that I was not aware about the separate PR. Thanks for the contribution.
>
> I will let Nixpkgs committers decide about it.

Hi @sheeeng, thank you very much for the comments!

I've updated the PR to contain two commits:
- `sure: init nixos module`
- `maintainers: add 74k1 to nixos sure module`

Regarding the maintainers commit, I specified the resource the change applies to, although I noticed that most similar commits simply use the format `maintainers: add/drop <user>`.
