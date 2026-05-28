From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: Upstream repackaged without changing versions, again
Date: Thu, 28 May 2026 02:17:04 +0000
Message-ID: <525089.c4560272893@nixpkgs.nixlore.dev>
In-Reply-To: <525089@nixpkgs.nixlore.dev>
References: <525089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525089#issuecomment-4560272893
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference:

```
% cd pkgs/by-name/_1/_1password-gui
% jq -r ".stable.darwin.version" sources.json
8.12.21
% jq ".stable.darwin.version = \"can't stop won't stop\"" sources.json | sponge sources.json
% ./update-sources.py stable/darwin/8.12.21
% git commit -m '...' sources.json
```
