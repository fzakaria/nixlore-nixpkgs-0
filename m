From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pyright: 1.1.410 -> 1.1.411
Date: Tue, 30 Jun 2026 12:08:49 +0000
Message-ID: <536991.c4843224879@nixpkgs.nixlore.dev>
In-Reply-To: <536991@nixpkgs.nixlore.dev>
References: <536991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536991#issuecomment-4843224879
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536991`
Commit: `0536966bb4ce4085011ac3d96c8308dadef7cf59`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nixpkgs-openjdk-updater

  :white_check_mark: 14 packages built:

- iocsearcher (python313Packages.iocsearcher)
- pyright
- python313Packages.docx2python
- python313Packages.nexusrpc
- python313Packages.temporalio
- python313Packages.types-lxml
- python313Packages.viser
- python314Packages.docx2python
- python314Packages.iocsearcher
- python314Packages.nexusrpc
- python314Packages.temporalio
- python314Packages.types-lxml
- python314Packages.viser
- vscode-extensions.ms-python.vscode-pylance

---

nixpkgs-openjdk-updater
<pre>    |
144 |       prefetch_result = subprocess.run(  # noqa: S603
145 | /         (
146 | |             &quot;nix&quot;,
147 | |             &quot;--extra-experimental-features&quot;,
148 | |             &quot;nix-command&quot;,
149 | |             &quot;store&quot;,
150 | |             &quot;prefetch-file&quot;,
151 | |             &quot;--json&quot;,
152 | |             &quot;--unpack&quot;,
153 | |             &quot;--name&quot;,
154 | |             &quot;source&quot;,
155 | |             repo.get_archive_link(&quot;tarball&quot;, latest_release_ref_name),
156 | |         ),
    | |_________^
157 |           check=True,
158 |           stdout=subprocess.PIPE,
    |

Found 1 error.</pre>
