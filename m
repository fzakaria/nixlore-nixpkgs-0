From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2025-08-10
Date: Mon, 18 Aug 2025 04:21:41 +0000
Message-ID: <432489.c3195052136@nixpkgs.nixlore.dev>
In-Reply-To: <432489@nixpkgs.nixlore.dev>
References: <432489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432489#issuecomment-3195052136
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gst-plugins-rs is still not building due to an error with a single plugin:

```
failures:

---- test_taic_x264 stdout ----

thread 'test_taic_x264' panicked at mux/mp4/tests/tests.rs:1081:9:
could not build encoding pipeline
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- test_taic_x264_no_sync stdout ----

thread 'test_taic_x264_no_sync' panicked at mux/mp4/tests/tests.rs:1298:9:
could not build encoding pipeline


failures:
    test_taic_x264
    test_taic_x264_no_sync

test result: FAILED. 41 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 2.33s

error: test failed, to rerun pass `-p gst-plugin-mp4 --test tests`
```

If someone has more context I would appreciate a fix
