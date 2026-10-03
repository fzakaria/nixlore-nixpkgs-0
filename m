From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/tenstorrent: init
Date: Sat, 03 Oct 2026 11:37:54 +0000
Message-ID: <569761.c5968789147@nixpkgs.nixlore.dev>
In-Reply-To: <569761@nixpkgs.nixlore.dev>
References: <569761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569761#issuecomment-5968789147
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created the [`tenstorrent`](https://github.com/orgs/NixOS/teams/tenstorrent) team on Github.
It will be included in `maintainers/github-teams.json` by the next weekly sync, enabling this PR to be merged.

Command to check the team's maintainers:
```console
nix eval -f lib teams.tenstorrent.githubMaintainers --json | jq '.[].github'
```

Command to list team's members:
```console
nix eval -f lib teams.tenstorrent.members --json | jq '.[].github'
```
