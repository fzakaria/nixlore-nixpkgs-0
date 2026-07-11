From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 1.55.1 -> 1.56.0
Date: Sat, 11 Jul 2026 13:26:50 +0000
Message-ID: <540268.c4946190342@nixpkgs.nixlore.dev>
In-Reply-To: <540268@nixpkgs.nixlore.dev>
References: <540268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540268#issuecomment-4946190342
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd that my build fails for x86_64-linux, but ofborg succeeded.

```
just> test readme::readme ... ok
just>
just> failures:
just>
just> ---- non_unicode::warn_for_non_unicode_justfile_path stdout ----
just>
just> thread 'non_unicode::warn_for_non_unicode_justfile_path' (7457) panicked at tests/non_unicode.rs:28:24:
just> called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: "Invalid or incomplete multibyte or wide character" }
just>
just> ---- non_unicode::warn_for_non_unicode_invocation_directory stdout ----
just>
just> thread 'non_unicode::warn_for_non_unicode_invocation_directory' (7456) panicked at tests/non_unicode.rs:11:24:
just> called `Result::unwrap()` on an `Err` value: Os { code: 84, kind: Uncategorized, message: "Invalid or incomplete multibyte or wide character" }
just> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
just>
just>
just> failures:
just>     non_unicode::warn_for_non_unicode_invocation_directory
just>     non_unicode::warn_for_non_unicode_justfile_path
just>
just> test result: FAILED. 1757 passed; 2 failed; 18 ignored; 0 measured; 5 filtered out; finished in 0.73s
just>
just> error: test failed, to rerun pass `--test integration`
```
