From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: add buildTestBinaries option, add tests
Date: Mon, 28 Jul 2025 15:15:19 +0000
Message-ID: <427334.rc2236905544@nixpkgs.nixlore.dev>
In-Reply-To: <427334.patch.1d2563835a20@nixpkgs.nixlore.dev>
References: <427334@nixpkgs.nixlore.dev> <427334.patch.1d2563835a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427334#discussion_r2236905544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/tests/build-test-binaries/go.mod b/pkgs/build-support/go/tests/build-test-binaries/go.mod
> @@ -0,0 +1,3 @@
> +module build-test-binaries
> +
> +go 1.24.4

```suggestion
go 1.24
```
