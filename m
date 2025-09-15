From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pypy: fix installPhase
Date: Mon, 15 Sep 2025 13:32:14 +0000
Message-ID: <442224.r3224642767@nixpkgs.nixlore.dev>
In-Reply-To: <442224@nixpkgs.nixlore.dev>
References: <442224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442224#pullrequestreview-3224642767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try to build pypy3Packages.bcrypt which currently fails like:

```
bcrypt>
bcrypt>   --- stderr
bcrypt>   error: Could not find _sysconfigdata*.py in /nix/store/pjn9iin3qyhinadzp0amj4p7ykg8iphb-pypy3.11-7.3.19/lib/pypy3.11
bcrypt> warning: build failed, waiting for other jobs to finish...
bcrypt> error: `cargo rustc --lib --message-format=json-render-diagnostics --manifest-path src/_bcrypt/Cargo.toml --target x86_64-unknown-linux-gnu --release -v --features pyo3/extension-module --crate-type cdylib --` failed with code 101
bcrypt>
bcrypt> ERROR Backend subprocess exited when trying to invoke build_wheel
```

and if that builds, I am convinced the layout is now better than before.
