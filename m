From: "3541" <3541@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: module maintainer review requests; nixos/modules: init meta.teams
Date: Sat, 14 Mar 2026 06:36:29 +0000
Message-ID: <499596.c4059751236@nixpkgs.nixlore.dev>
In-Reply-To: <499596@nixpkgs.nixlore.dev>
References: <499596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499596#issuecomment-4059751236
X-GitHub-Login: 3541
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil I'm seeing some pretty suspicious behavior in #476183, given the commit here mentions "fix wrong nixpkgs being used".

I'm definitely rebased after that commit, but `eval.compare` is failing and complaining that the new `bazel_9` attribute does not exist (see https://github.com/NixOS/nixpkgs/actions/runs/23081031109/job/67050461977?pr=476183).

Is it possible this is related? At a glance the output suggests to me that it is using a base/trusted version of nixpkgs where it should be using the PR's version. This passed on an earlier version of the PR.

Edit: ah, apologies. I see this is already reported at #499751
