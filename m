From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ci/bot: opted-out reviewers are re-requested
Date: Mon, 15 Jun 2026 19:42:21 +0000
Message-ID: <532030.c4711760548@nixpkgs.nixlore.dev>
In-Reply-To: <532030@nixpkgs.nixlore.dev>
References: <532030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532030#issuecomment-4711760548
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also happening to me in [#514080](https://github.com/NixOS/nixpkgs/pull/514080), with the additional note that I'm not sure why CI grabbed me to begin with.

According to the [comparison artifact](https://github.com/NixOS/nixpkgs/actions/runs/26779974193?pr=514080#artifacts)'s `maintainers.json`, you're the maintainer of `installFonts` which the PR affected:
```shell
$ gh api /users/pancaek --jq .id
20342389
```

```json
"20342389":[{"attrPath":["installFonts"]}]
```
