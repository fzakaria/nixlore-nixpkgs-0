From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Fri, 25 Jul 2025 13:08:25 +0000
Message-ID: <427334.c3117749976@nixpkgs.nixlore.dev>
In-Reply-To: <427334@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#issuecomment-3117749976
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only thing that was a little surprising to me was to see `result` be the test results. Just from the option name `buildTestBinaries` I would have assumed to find the compiled bin in `result/`.

Not sure what you mean, the output is the compiled test binary.

```sh
nix-build --attr tests.go.build-test-binaries.testPackage
ls result/bin/
```

Maybe you executed 

```
nix-build --attr tests.go.build-test-binaries
```

instead? That's the test output.
