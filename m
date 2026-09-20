From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: beanhub-cli
Date: Sun, 20 Sep 2026 16:40:00 +0000
Message-ID: <561941.c5751147566@nixpkgs.nixlore.dev>
In-Reply-To: <561941@nixpkgs.nixlore.dev>
References: <561941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561941#issuecomment-5751147566
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fangpenlin It looks like the update bot is failing on this package due to a dependency error: https://nixpkgs-update-logs.nix-community.org/beanhub-cli/2026-09-18.log
```
Checking runtime dependencies for beanhub_cli-3.3.0-py3-none-any.whl
  - beancount-data not installed
  - beancount-exporter not installed
  - beanhub-import<2,>=1.4.1 not satisfied by version 1.3.0
  - fastapi-mcp not installed
  - orjson not installed
```
