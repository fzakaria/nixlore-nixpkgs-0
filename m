From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {gns3-server,gns3-gui}: 2.2.59 -> 2.2.61
Date: Tue, 10 Nov 2026 16:52:40 +0000
Message-ID: <586239.c6773494933@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239#issuecomment-6773494933
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 586239 --tests`
Commit: [`bcfe99d10b57f0b4c02a2de4fb297930f9bbb230`](https://github.com/NixOS/nixpkgs/commit/bcfe99d10b57f0b4c02a2de4fb297930f9bbb230) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcfe99d10b57f0b4c02a2de4fb297930f9bbb230..pull/586239/head))
Merge: [`d4233382af71b396d40aa3c7ae0adf993eac5771`](https://github.com/NixOS/nixpkgs/commit/d4233382af71b396d40aa3c7ae0adf993eac5771)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/42857395655/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- gns3-gui.tests.version
- gns3-server.tests.version
- gns3-server.tests.gns3-server
:white_check_mark: 2 packages built:

- gns3-server
- gns3-gui

---
### `aarch64-linux`
:x: 2 packages failed to build:

- gns3-server
- gns3-server.tests.version
:white_check_mark: 1 test built:

- gns3-gui.tests.version
:white_check_mark: 1 package built:

- gns3-gui
:grey_question: 1 package not supported on this runner:

- gns3-server.tests.gns3-server

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
