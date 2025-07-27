From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: 1.2.0 -> 1.2.1
Date: Sun, 27 Jul 2025 03:41:31 +0000
Message-ID: <428025.c3123840540@nixpkgs.nixlore.dev>
In-Reply-To: <428025@nixpkgs.nixlore.dev>
References: <428025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428025#issuecomment-3123840540
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpkgs-update-logs.nix-community.org/lima/2025-07-27.log

```
There might already be an open PR for this update:
- lima-additional-guestagents: 1.2.0 -> 1.2.1
  URL "https://api.github.com/repos/NixOS/nixpkgs/issues/428025"
```

https://github.com/nix-community/nixpkgs-update/blob/f148a5d315eaf7c6985a50a05d94629022ac4812/src/GH.hs#L216-L240

It seems this PR's title caused the updater PR creation to be skipped.
I've seen this pattern with the gopass and gopass-hibp packages.
Based on this, we'll need to manually create update PRs for lima and lima-additional-guestagents for now.
