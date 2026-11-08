From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: 0.16.0 -> 0.21.0
Date: Sun, 08 Nov 2026 00:49:22 +0000
Message-ID: <581700.c6715251603@nixpkgs.nixlore.dev>
In-Reply-To: <581700@nixpkgs.nixlore.dev>
References: <581700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581700#issuecomment-6715251603
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581700`
Commit: `f4caad0be9afee5c4ff78aa16fa7c6e1874afe6d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- photocraft

---

photocraft
<pre>thread &#x27;cli::convert_opens_a_raw_at_the_raw_defaults_resolution&#x27; (10756) panicked at apps/photocraft-cli/tests/it/cli.rs:1436:84:
called `Result::unwrap()` on an `Err` value: PsdImportBudget { required: 572960, limit: 0 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- cli::tiff_output_is_flat_unless_tiff_layers_is_given stdout ----

thread &#x27;cli::tiff_output_is_flat_unless_tiff_layers_is_given&#x27; (11367) panicked at apps/photocraft-cli/tests/it/cli.rs:42:5:
exit ExitStatus(unix_wait_status(256))
stdout:
stderr: error: PSD import needs an estimated 305172 bytes of pixel memory; limit is 0 bytes

failures:
    cli::convert_opens_a_raw_at_the_raw_defaults_resolution
    cli::tiff_output_is_flat_unless_tiff_layers_is_given

test result: FAILED. 60 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.49s

error: test failed, to rerun pass `-p photocraft-cli --test it`</pre>
