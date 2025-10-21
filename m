From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/by-name-overlay: remove optimization TODO
Date: Tue, 21 Oct 2025 18:31:41 +0000
Message-ID: <454148.c3428706024@nixpkgs.nixlore.dev>
In-Reply-To: <454148@nixpkgs.nixlore.dev>
References: <454148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454148#issuecomment-3428706024
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this PR:

```
Benchmark 1: nix-instantiate --eval -A hello .
  Time (mean ± σ):     188.9 ms ±   6.3 ms    [User: 115.9 ms, System: 71.2 ms]
  Range (min … max):   177.3 ms … 206.1 ms    100 runs
```

With this PR:

```
Benchmark 1: nix-instantiate --eval -A hello .
  Time (mean ± σ):     227.1 ms ±   7.0 ms    [User: 150.3 ms, System: 74.4 ms]
  Range (min … max):   210.6 ms … 244.8 ms    100 runs
```
