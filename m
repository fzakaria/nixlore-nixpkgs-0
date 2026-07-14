From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Tue, 14 Jul 2026 15:55:44 +0000
Message-ID: <541251.c4971231298@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4971231298
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems your git commit history is a bit tangled after your rebase,

Firstly you shouldn't have a commit titled: `papermc: rebase commits`, it should describe the changes you've made. 
```
papermc: migrate updateScript to api v3
```
This commit should only contain changes to the `update.py` script, it currently changes `versions.json` as well. Changes to `versions.json` should be in the `papermc: 1.21.10-129 -> 26.2-60` commit as this is what updates the derivation.

Give this video on [**interactive rebasing**](https://youtu.be/42392W7SgnE) a watch and give these nixpkgs docs a read:
- https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests - talks about rebasing
- https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions - commit conventions
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions - commit conventions
