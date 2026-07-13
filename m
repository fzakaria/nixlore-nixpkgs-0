From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Mon, 13 Jul 2026 09:15:47 +0000
Message-ID: <541251.c4956348251@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4956348251
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks you for your contribution! 
Make sure to follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) when submitting a PR.

The title of this PR and the commit should begin with `papermc: (desc here)`, e.g.
  `papermc: update versions, migrate updateScript to v3 api`

Putting emphasis on the `papermc: (short desc here)` as this allows nixpkgs-ci to correctly run and identify what package this PR updates, which allows the relevant maintainers to be notified, etc.

Also, this package updates the `versions.json` file, which updates the version of the derivation, this should be included in a separate commit, that describes the versions added or change using conventional commits. 

The PR should reflect this, e.g.  `papermc: update versions, migrate updateScript to v3 api`. Where in the body of the commit that updates the papermc versions, it lists the exact changes to each attribute.

```
papermc: update multiple versions

papermc: 1.21.11-69 -> 26-2.20
papermcServers.papermc-1_21: 1.21.11-69 -> 1.21.11-132
```
and so on...
