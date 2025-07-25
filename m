From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Fri, 25 Jul 2025 13:15:41 +0000
Message-ID: <427334.c3117780046@nixpkgs.nixlore.dev>
In-Reply-To: <427334@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#issuecomment-3117780046
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> nix-build --attr tests.go.build-test-binaries.testPackage
> ```

Ah, indeed! My mistake, the `nix-build` command I used did not provide this, but probably also a bad choice for this.

I retract my previous statement 😄
