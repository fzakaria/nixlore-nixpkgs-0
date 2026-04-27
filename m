From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.0 -> 5.0.0a6
Date: Mon, 27 Apr 2026 20:59:39 +0000
Message-ID: <458743.c4330410416@nixpkgs.nixlore.dev>
In-Reply-To: <458743@nixpkgs.nixlore.dev>
References: <458743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458743#issuecomment-4330410416
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `nix-update` now properly picks up the correct version (`4.11.0`) instead of alpha, so this can be closed.

@r-ryantm seems to think the same
```
$ curl -LsS https://nixpkgs-update-logs.nix-community.org/~supervisor/queue.html | rg cyclopts
            <td>4.10.2 4.11.0 https://repology.org/project/python:cyclopts/versions</td>
```
