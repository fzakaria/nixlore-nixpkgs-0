From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchFromBitbucket: expand and add `fetchgit` backend
Date: Sat, 04 Oct 2025 21:26:16 +0000
Message-ID: <448621.c3368549358@nixpkgs.nixlore.dev>
In-Reply-To: <448621@nixpkgs.nixlore.dev>
References: <448621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448621#issuecomment-3368549358
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448621`
Commit: `7ded623af77b1d0c4a330b7b5f53bd1b63c6257a`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.fetchFromBitbucket.withEncodedWhitespace

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- tests.fetchFromBitbucket.withEncodedWhitespaceGit
- tests.fetchFromBitbucket.withoutWhitespace

---

Error logs: `x86_64-linux`

tests.fetchFromBitbucket.withEncodedWhitespace
<pre>  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download withWhitespace-salted-w6hgcsrr6cny from any mirror</pre>
