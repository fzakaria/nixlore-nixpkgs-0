From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smfh: 1.6 -> 1.7
Date: Fri, 24 Jul 2026 04:53:30 +0000
Message-ID: <545118.c5066276569@nixpkgs.nixlore.dev>
In-Reply-To: <545118@nixpkgs.nixlore.dev>
References: <545118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545118#issuecomment-5066276569
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

failures:
    test_multiple_files_in_dir_one_is_fixed

test result: FAILED. 15 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `--test tests`
error: Cannot build '/nix/store/bwhyvzm0i7wqza11wbn2ggfp3x08b41b-markdown-code-runner-0.5.1.drv'.
       Reason: builder failed with exit code 101.
```

@NixOS/nix-formatting @drupol looks like markdown-code-runner failing to build.
