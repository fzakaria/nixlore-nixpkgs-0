From: "RossBrunton" <RossBrunton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-appservice-discord: `nodeAppDir` missing error after update to 26.05
Date: Thu, 04 Jun 2026 21:53:10 +0000
Message-ID: <527654.c4626377472@nixpkgs.nixlore.dev>
In-Reply-To: <527654@nixpkgs.nixlore.dev>
References: <527654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527654#issuecomment-4626377472
X-GitHub-Login: RossBrunton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 25.11, looking at the systemd file, the `WorkingDirectory` seems to be `/nix/store/pzv89pp5z8nznbz2k05lhk11l4wnclfc-matrix-appservice-discord-4.0.0/libexec/matrix-appservice-discord/deps/matrix-appservice-discord` which contains the following files:

```
build        CHANGELOG.md  CONTRIBUTING.md  docs     logfile.log.2026-04-02     node_modules  pyproject.toml  screenshot.png  src   tools          yarn.lock
changelog.d  config        Dockerfile       LICENSE  matrix-appservice-discord  package.json  README.md       scripts         test  tsconfig.json
```

I'll post the build for 26.05 when I can get it to build (it seems to need to build NodeJS 20 from scratch first, which my poor server can't handle).
