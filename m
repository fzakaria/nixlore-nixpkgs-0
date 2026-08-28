From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: 0.30.10 -> 0.30.12
Date: Fri, 28 Aug 2026 19:42:35 +0000
Message-ID: <557079.c5457007225@nixpkgs.nixlore.dev>
In-Reply-To: <557079@nixpkgs.nixlore.dev>
References: <557079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557079#issuecomment-5457007225
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nixpkgs-review pr 557079` against current master (which now includes the typer fix from #557367):

```
6 packages built:
klayout lctime python313Packages.gdsfactory python313Packages.kfactory python313Packages.klayout python314Packages.klayout
```

All packages, including the previously-failing `kfactory`/`gdsfactory`, build cleanly now.
