From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost: 10.11.15 -> 11.6.1
Date: Mon, 27 Apr 2026 00:18:10 +0000
Message-ID: <513665.c4323393873@nixpkgs.nixlore.dev>
In-Reply-To: <513665@nixpkgs.nixlore.dev>
References: <513665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513665#issuecomment-4323393873
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
┏━ 4 Errors:
 ⋮
┃          /nix/store/ik18axyi8q4n6h37icazi8641m140xxv-mattermost-11.6.1
┃        Last 12 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/86hbcncq6i0rvmgdfqr43x29yhsayqqi-source
┃        > source root is source
┃        > Running phase: patchPhase
┃        > Running phase: updateAutotoolsGnuConfigScriptsPhase
┃        > Running phase: configurePhase
┃        > Running phase: buildPhase
┃        > Created go.work file
┃        > Building subPackage ./cmd/mattermost
┃        > Building subPackage ./cmd/mmctl
┃        > # github.com/mattermost/mattermost/server/v8/cmd/mmctl
┃        > link: github.com/mattermost/mattermost/server/v8/channels/app: reference to nonexistent package github.com/mattermost/mattermost/server/v8/platfor…
┃        For full logs, run:
┃          nix log /nix/store/l5y7k5smz7kllfkfr2w7l936nnpqdhkn-mattermost-11.6.1.drv
```
