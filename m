From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.4.0 -> 4.5.0
Date: Tue, 17 Feb 2026 18:26:34 +0000
Message-ID: <491437.c3916423077@nixpkgs.nixlore.dev>
In-Reply-To: <491437@nixpkgs.nixlore.dev>
References: <491437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491437#issuecomment-3916423077
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

linux tests are failing

```
fish-x86_64-linux> failures:
fish-x86_64-linux>
fish-x86_64-linux> ---- terminal::tests::sgr_combining stdout ----
fish-x86_64-linux>
fish-x86_64-linux> thread 'terminal::tests::sgr_combining' (17380) panicked at src/terminal.rs:805:9:
fish-x86_64-linux> assertion `left == right` failed
fish-x86_64-linux>   left: ""
fish-x86_64-linux>  right: "\u{1b}[m"
fish-x86_64-linux>
fish-x86_64-linux>
fish-x86_64-linux> failures:
fish-x86_64-linux>     terminal::tests::sgr_combining
fish-x86_64-linux>
fish-x86_64-linux> test result: FAILED. 175 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.46s
fish-x86_64-linux>
fish-x86_64-linux> test history::history::tests::test_history_merge ... ok
fish-x86_64-linux>
fish-x86_64-linux> failures:
fish-x86_64-linux>
fish-x86_64-linux> ---- terminal::tests::sgr_combining stdout ----
fish-x86_64-linux>
fish-x86_64-linux> thread 'terminal::tests::sgr_combining' (17374) panicked at src/terminal.rs:805:9:
fish-x86_64-linux> assertion `left == right` failed
fish-x86_64-linux>   left: ""
fish-x86_64-linux>  right: "\u{1b}[m"
fish-x86_64-linux>
fish-x86_64-linux>
fish-x86_64-linux> failures:
fish-x86_64-linux>     terminal::tests::sgr_combining
fish-x86_64-linux>
fish-x86_64-linux> test result: FAILED. 175 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.47s
fish-x86_64-linux>
fish-x86_64-linux> error: test failed, to rerun pass `-p fish --lib`
fish-x86_64-linux> error: test failed, to rerun pass `-p fish --lib`
fish-x86_64-linux> FAILED: [code=101] CMakeFiles/fish_run_tests /build/source/build/CMakeFiles/fish_run_tests
```
