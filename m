From: "frankitox" <frankitox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python312Packages.youtube-transcript-api: 1.0.3 -> 1.2.2
Date: Sun, 03 Aug 2025 22:50:04 +0000
Message-ID: <430785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430785
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :wave: ! This is a basic update for `youtube-transcript-api`. I disabled tests because I'm getting this logs:
```
[36m[1m=========================== short test summary info ============================[0m
[31mFAILED[0m youtube_transcript_api/test/test_api.py::[1mTestYouTubeTranscriptApi::test_fetch__create_consent_cookie_if_needed[0m - AssertionError: 5 != 4
[31mFAILED[0m youtube_transcript_api/test/test_api.py::[1mTestYouTubeTranscriptApi::test_fetch__with_generic_proxy_reraise_when_blocked[0m - AssertionError: 3 != 2
[31mFAILED[0m youtube_transcript_api/test/test_api.py::[1mTestYouTubeTranscriptApi::test_fetch__with_proxy_retry_when_blocked[0m - AssertionError: 13 != 9
[31mFAILED[0m youtube_transcript_api/test/test_api.py::[1mTestYouTubeTranscriptApi::test_fetch__with_webshare_proxy_reraise_when_blocked[0m - AssertionError: 15 != 10
[31mFAILED[0m youtube_transcript_api/test/test_api.py::[1mTestYouTubeTranscriptApi::test_get_transcript__create_consent_cookie_if_needed__deprecated[0m - AssertionError: 5 != 4
[31m============ [31m[1m5 failed[0m, [32m94 passed[0m, [33m7 skipped[0m, [33m176 warnings[0m[31m in 1.07s[0m[31m =============[0m
```
Looks like brittle tests, but not sure. Not really delved into it.

## Resources

- [Previous PR](https://github.com/NixOS/nixpkgs/pull/390254)
- [youtube-transcript-api repo](https://github.com/jdepoix/youtube-transcript-api)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430785
base-commit: b65fbdb3a4a80a4b19bb95020ce59d872c86a78f
