From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: fix isatty with detached buffers on python 3.14
Date: Mon, 09 Nov 2026 13:08:28 +0000
Message-ID: <585436.c6740835391@nixpkgs.nixlore.dev>
In-Reply-To: <585436@nixpkgs.nixlore.dev>
References: <585436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585436#issuecomment-6740835391
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 585436`
Commit: [`5e85f4de6ad2cbdeec15d2c110889a36d0a2709c`](https://github.com/NixOS/nixpkgs/commit/5e85f4de6ad2cbdeec15d2c110889a36d0a2709c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e85f4de6ad2cbdeec15d2c110889a36d0a2709c..pull/585436/head))
Merge: [`2286c515464e555f458ccbc975bddb719a4fc7dd`](https://github.com/NixOS/nixpkgs/commit/2286c515464e555f458ccbc975bddb719a4fc7dd)

Triggered by @MiniHarinn (52773156)
Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/42621694448/attempts/1

---
### `x86_64-linux`
:x: 5 packages failed to build:

- renode
- renode-unstable
- robotframework-tidy
- renode-unstable-bin
- renode-bin
:white_check_mark: 25 packages built:

- python313Packages.robotframework
- python313Packages.robomachine
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-sshlibrary
- python313Packages.robotstatuschecker
- python313Packages.robotsuite
- python313Packages.robotframework-requests
- python314Packages.robotframework
- python314Packages.robomachine
- python313Packages.robotframework-excellib
- python314Packages.robotframework-excellib
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary
- python314Packages.robotframework-selenium2library
- python314Packages.robotframework-seleniumlibrary
- python314Packages.robotframework-requests
- python314Packages.robotstatuschecker
- python314Packages.robotsuite
- python314Packages.robotframework-pythonlibcore
- python314Packages.robotframework-sshlibrary
- strictdoc

---
### `aarch64-linux`
:x: 3 packages failed to build:

- robotframework-tidy
- renode
- renode-unstable
:white_check_mark: 25 packages built:

- python313Packages.robotframework
- python313Packages.robomachine
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-sshlibrary
- python313Packages.robotstatuschecker
- python313Packages.robotsuite
- python313Packages.robotframework-requests
- python314Packages.robotframework
- python314Packages.robomachine
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary
- python314Packages.robotframework-pythonlibcore
- python314Packages.robotframework-requests
- python314Packages.robotframework-selenium2library
- python314Packages.robotframework-seleniumlibrary
- python314Packages.robotframework-sshlibrary
- python314Packages.robotstatuschecker
- python314Packages.robotsuite
- python313Packages.robotframework-excellib
- python314Packages.robotframework-excellib
- strictdoc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 25 packages failed to build:

- python313Packages.robomachine
- python313Packages.robotframework
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-databaselibrary
- python313Packages.robotframework-excellib
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-requests
- python313Packages.robotframework-selenium2library
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-sshlibrary
- python313Packages.robotstatuschecker
- python313Packages.robotsuite
- python314Packages.robomachine
- python314Packages.robotframework
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary
- python314Packages.robotframework-excellib
- python314Packages.robotframework-pythonlibcore
- python314Packages.robotframework-requests
- python314Packages.robotframework-selenium2library
- python314Packages.robotframework-seleniumlibrary
- python314Packages.robotframework-sshlibrary
- python314Packages.robotstatuschecker
- python314Packages.robotsuite
- robotframework-tidy
