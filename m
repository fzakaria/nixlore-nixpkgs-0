From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase91: init at 0.3.2
Date: Mon, 30 Mar 2026 22:59:34 +0000
Message-ID: <504526.r4033692303@nixpkgs.nixlore.dev>
In-Reply-To: <504526@nixpkgs.nixlore.dev>
References: <504526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504526#pullrequestreview-4033692303
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After making the package accessible, it does not build:
```
> Validating consistency between /build/source/Cargo.lock and /build/pybase91-0.2.1-vendor/Cargo.lock
> /nix/store/355mp4ns4042sb5p51rx3ys4mlliiwc5-diffutils-3.12/bin/diff: /build/source/Cargo.lock: No such file or directory
> ERROR: Missing Cargo.lock from src. Expected to find it at: /build/source/Cargo.lock
> Hint: You can use the cargoPatches attribute to add a Cargo.lock manually to the build.
```
