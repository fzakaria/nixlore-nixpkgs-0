From: "Vo1dSh4d0w" <Vo1dSh4d0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Mon, 30 Nov 2026 08:10:30 +0000
Message-ID: <573214.c7272573019@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214#issuecomment-7272573019
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is output of the new build, using your exact command:
```
❯ nix build "github:nixos/nixpkgs/refs/pull/573214/merge#cloudfoundry-cli.tests.with-plugins" --impure --print-out-paths
/nix/store/h11bzks7fcib941as5xzj36kwsyn2qp5-cloudfoundry-cli-with-plugins-test
```
