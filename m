From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Test `nixosTests.podman`: sleep: command not found
Date: Wed, 17 Sep 2025 17:38:53 +0000
Message-ID: <443423.c3303970381@nixpkgs.nixlore.dev>
In-Reply-To: <443423@nixpkgs.nixlore.dev>
References: <443423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443423#issuecomment-3303970381
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can easily fix the `sleep` issue like this: [...]

a) Is the `runtimeShell` replacement needed? `/bin/sh` should always be there.
b) I think, this should also go behind the "if on linux" condition
c) Do you open a PR?
