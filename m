From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papis: 0.14.1 -> 0.15.0
Date: Wed, 11 Feb 2026 00:46:55 +0000
Message-ID: <489031.c3881525093@nixpkgs.nixlore.dev>
In-Reply-To: <489031@nixpkgs.nixlore.dev>
References: <489031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489031#issuecomment-3881525093
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, it consistently fails here:
```
┃        >
┃        > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
┃        > =========================== short test summary info ============================
┃        > FAILED tests/commands/test_add.py::test_add_link_cli - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='arxiv.org', ...
┃        > FAILED tests/commands/test_add.py::test_add_folder_name_cli - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='arxiv.org', ...
┃        > FAILED tests/test_importer.py::test_get_matching_importers_by_name - urllib.error.URLError: <urlopen error [Errno -3] Temporary failure in name ...
┃        > FAILED tests/test_importer.py::test_matching_importers_by_uri - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='arxiv.org', ...
┃        > = 4 failed, 232 passed, 7 skipped, 2 deselected, 9 xfailed, 19 warnings in 24.47s =
┃        For full logs, run:
┃          nix log /nix/store/09wvwg9nkpz6jyym5qnxg78c5c3qn6i7-python3.13-papis-0.15.0.drv
┣━ Dependency Graph:
┃ ┌─ ✔ python3.13-papis-0.15.0 ⏱ 27s
┃ ⏸ review-shell
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 1 │ ⏸ 1 │ ⚠ Exited with 3 errors reported by nix at 01:35:47 after 29s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/489031
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
papis papis.dist
```
