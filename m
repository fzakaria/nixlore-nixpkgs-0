From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gst-thumbnailers: 1.0.alpha.1 -> 1.0.0; several improvements
Date: Sat, 18 Apr 2026 15:36:20 +0000
Message-ID: <505128.c4274013512@nixpkgs.nixlore.dev>
In-Reply-To: <505128@nixpkgs.nixlore.dev>
References: <505128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505128#issuecomment-4274013512
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505128  -a gst-thumbnailers.passthru.tests`
Commit: [`4805cfba97134f2e60acc50873181f3057fec629`](https://github.com/NixOS/nixpkgs/commit/4805cfba97134f2e60acc50873181f3057fec629) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4805cfba97134f2e60acc50873181f3057fec629..pull/505128/head))
Merge: [`bf3464dfa4cb01065cd6f32b8c5d8d99eb57d031`](https://github.com/NixOS/nixpkgs/commit/bf3464dfa4cb01065cd6f32b8c5d8d99eb57d031)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24607897422

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- constrict
- gst-thumbnailers
- gst-thumbnailers.passthru.tests.thumbnailers

---

Error logs: `x86_64-linux`

gst-thumbnailers
<pre>
failures:
    test_audio_thumbnailer
    test_video_thumbnailer

test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.25s

error: test failed, to rerun pass `--test test`

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           64.07s   exit status 101

Summary of Failures:

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           64.07s   exit status 101

Ok:                0
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- constrict
- gst-thumbnailers
- gst-thumbnailers.passthru.tests.thumbnailers

---

Error logs: `aarch64-linux`

gst-thumbnailers
<pre>
failures:
    test_audio_thumbnailer
    test_video_thumbnailer

test result: FAILED. 1 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.27s

error: test failed, to rerun pass `--test test`

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           50.83s   exit status 101

Summary of Failures:

1/1 gst-thumbnailers:Cargo tests (main application) FAIL           50.83s   exit status 101

Ok:                0
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>
