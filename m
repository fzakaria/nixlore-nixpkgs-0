From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdfried: 0.15.0 -> 0.22.0
Date: Fri, 05 Jun 2026 15:23:14 +0000
Message-ID: <527560.c4633050207@nixpkgs.nixlore.dev>
In-Reply-To: <527560@nixpkgs.nixlore.dev>
References: <527560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527560#issuecomment-4633050207
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527560`
Commit: `da803395904c86bbc88e6bf75864733f2bda33ce`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdfried

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mdfried

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- mdfried

---

mdfried
<pre>   11    11 │ &quot;   𜴶.🭯.🭢🬼🬿.🬠                                                                    &quot;
   12    12 │ &quot;   ⠈▔ 🭢▔΄ ▔΄                                                                    &quot;
   13    13 │ &quot;␛[80X␛[?7l␛[1B␛[80X␛[?7l␛[1A␛]66;s=2:n=7:d=7:w=7;Another␛\␛]66;s=2:n=7:d=7:w=7; header␛\&quot; Hidden by multi-width symbols: [(1, &quot;o&quot;), (2, &quot;o&quot;), (3, &quot;d&quot;), (4, &quot;b&quot;), (5, &quot;y&quot;), (6, &quot;e&quot;), (7, &quot;.&quot;), (8, &quot; &quot;), (9, &quot; &quot;), (10, &quot; &quot;), (11, &quot; &quot;), (12, &quot; &quot;), (13, &quot; &quot;), (14, &quot; &quot;), (15, &quot; &quot;), (16, &quot; &quot;), (17, &quot; &quot;), (18, &quot; &quot;), (19, &quot; &quot;), (20, &quot; &quot;), (21, &quot; &quot;), (22, &quot; &quot;), (23, &quot; &quot;), (24, &quot; &quot;), (25, &quot; &quot;), (26, &quot; &quot;), (27, &quot; &quot;), (28, &quot; &quot;), (29, &quot; &quot;), (30, &quot; &quot;), (31, &quot; &quot;), (32, &quot; &quot;), (33, &quot; &quot;), (34, &quot; &quot;), (35, &quot; &quot;), (36, &quot; &quot;), (37, &quot; &quot;), (38, &quot; &quot;), (39, &quot; &quot;), (40, &quot; &quot;), (41, &quot; &quot;), (42, &quot; &quot;), (43, &quot; &quot;), (44, &quot; &quot;), (45, &quot; &quot;), (46, &quot; &quot;), (47, &quot; &quot;), (48, &quot; &quot;), (49, &quot; &quot;), (50, &quot; &quot;), (51, &quot; &quot;), (52, &quot; &quot;), (53, &quot; &quot;), (54, &quot; &quot;), (55, &quot; &quot;), (56, &quot; &quot;), (57, &quot; &quot;), (58, &quot; &quot;), (59, &quot; &quot;), (60, &quot; &quot;), (61, &quot; &quot;), (62, &quot; &quot;), (63, &quot; &quot;), (64, &quot; &quot;), (65, &quot; &quot;), (66, &quot; &quot;), (67, &quot; &quot;), (68, &quot; &quot;), (69, &quot; &quot;), (70, &quot; &quot;), (71, &quot; &quot;), (72, &quot; &quot;), (73, &quot; &quot;), (74, &quot; &quot;), (75, &quot; &quot;), (76, &quot; &quot;), (77, &quot; &quot;), (78, &quot; &quot;), (79, &quot; &quot;)]␊
   14    14 │ &quot;                                                                                &quot;
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;tests::parse&#x27; (14897) panicked at /build/mdfried-0.21.0-vendor/source-registry-0/insta-1.45.0/src/runtime.rs:708:13:
snapshot assertion for &#x27;first parse done&#x27; failed in line 540

failures:
    tests::parse
    tests::reload_add_image
    tests::reload_move_image

test result: FAILED. 27 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

error: test failed, to rerun pass `--bin mdfried`</pre>
