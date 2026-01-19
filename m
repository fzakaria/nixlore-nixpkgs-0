From: "zluda-violet" <zluda-violet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zluda: Needs Git LFS checkout (fails with `error: Invalid bitcode signature` due to missing files)
Date: Mon, 19 Jan 2026 20:03:41 +0000
Message-ID: <481739.c3769941244@nixpkgs.nixlore.dev>
In-Reply-To: <481739@nixpkgs.nixlore.dev>
References: <481739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481739#issuecomment-3769941244
X-GitHub-Login: zluda-violet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a sidenote, this part:

```
  # xtask doesn't support passing --target, but nix hooks expect the folder structure from when it's set
  env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.cargoShortTarget;
```

should not be necessary any more.
