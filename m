From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acgtk: fix build on darwin and add update-script
Date: Sat, 16 May 2026 13:49:45 +0000
Message-ID: <520924.c4467042150@nixpkgs.nixlore.dev>
In-Reply-To: <520924@nixpkgs.nixlore.dev>
References: <520924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520924#issuecomment-4467042150
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520924`
Commit: [`108e5ec6dd56514aadb60ecee310085b0b894e96`](https://github.com/NixOS/nixpkgs/commit/108e5ec6dd56514aadb60ecee310085b0b894e96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/108e5ec6dd56514aadb60ecee310085b0b894e96..pull/520924/head))
Merge: [`7b792ef8a3c55af9f78764588f975db3b75f9def`](https://github.com/NixOS/nixpkgs/commit/7b792ef8a3c55af9f78764588f975db3b75f9def)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/25963481687

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- acgtk

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- acgtk

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- acgtk

---

Error logs: `x86_64-darwin`

acgtk
<pre>
Done: 99% (1509/1517, 8 left) (jobs: 2)

Done: 99% (1510/1517, 7 left) (jobs: 2)

Done: 99% (1511/1517, 6 left) (jobs: 2)

Done: 99% (1513/1517, 4 left) (jobs: 1)

File &quot;src/scripting/dune&quot;, lines 33-36, characters 0-67:
33 | (rule
34 |  (action
35 |   (with-stdout-to doc.mld_part
36 |    (run ./doc.exe))))
(cd _build/default/src/scripting &amp;&amp; ./doc.exe) &gt; _build/default/src/scripting/doc.mld_part
Fatal error: exception Out of memory
Done: 99% (1513/1517, 4 left) (jobs: 1)

Done: 99% (1513/1517, 4 left) (jobs: 1)
                                       </pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- acgtk

---

Error logs: `aarch64-darwin`

acgtk
<pre>
Done: 99% (1505/1517, 12 left) (jobs: 3)

Done: 99% (1507/1517, 10 left) (jobs: 3)

Done: 99% (1508/1517, 9 left) (jobs: 3)

Done: 99% (1510/1517, 7 left) (jobs: 2)

File &quot;src/scripting/dune&quot;, lines 33-36, characters 0-67:
33 | (rule
34 |  (action
35 |   (with-stdout-to doc.mld_part
36 |    (run ./doc.exe))))
(cd _build/default/src/scripting &amp;&amp; ./doc.exe) &gt; _build/default/src/scripting/doc.mld_part
Fatal error: exception Out of memory
Done: 99% (1510/1517, 7 left) (jobs: 2)

Done: 99% (1511/1517, 6 left, 1 failed) (jobs: 1)
                                                 </pre>
