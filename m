From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Sun, 17 Aug 2025 15:42:50 +0000
Message-ID: <433687.c3194465205@nixpkgs.nixlore.dev>
In-Reply-To: <433687@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#issuecomment-3194465205
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error from my build:

```
Aug 17 15:38:48 fwminex deployerbot-start[1738472]: error: builder for '/nix/store/9ykkxdssm9gif9ykc2xnvmx3mzrr9fnx-golangci-lint-2.4.0.drv' failed with exit code 1;
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        last 9 log lines:
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Running phase: unpackPhase
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > unpacking source archive /nix/store/9kqxbnak420y8a9mliwbcdz8a0czmccq-source
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > source root is source
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Running phase: patchPhase
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Running phase: updateAutotoolsGnuConfigScriptsPhase
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Running phase: configurePhase
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Running phase: buildPhase
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > Building subPackage ./cmd/golangci-lint
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        > go: go.mod requires go >= 1.24.0 (running go 1.23.12; GOTOOLCHAIN=local)
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:        For full logs, run:
Aug 17 15:38:48 fwminex deployerbot-start[1738472]:          nix log /nix/store/9ykkxdssm9gif9ykc2xnvmx3mzrr9fnx-golangci-lint-2.4.0.drv
```
