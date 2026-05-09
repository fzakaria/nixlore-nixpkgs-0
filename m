From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-gitlab: 8.2.0 -> 8.4.0
Date: Sat, 09 May 2026 12:18:58 +0000
Message-ID: <516867.c4412501168@nixpkgs.nixlore.dev>
In-Reply-To: <516867@nixpkgs.nixlore.dev>
References: <516867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516867#issuecomment-4412501168
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516867`
Commit: `63374059959bb8082d86c3ccd0d311a2e1377ec3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 9 packages built:

- datalad (python313Packages.datalad)
- gitlab-art
- marge-bot
- packj
- python313Packages.heudiconv
- python313Packages.python-gitlab
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.python-gitlab

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 9 packages built:

- datalad (python313Packages.datalad)
- gitlab-art
- marge-bot
- packj
- python313Packages.heudiconv
- python313Packages.python-gitlab
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.python-gitlab

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 9 packages built:

- datalad (python313Packages.datalad)
- gitlab-art
- marge-bot
- packj
- python313Packages.heudiconv
- python313Packages.python-gitlab
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.python-gitlab

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- python313Packages.datalad-next
- python314Packages.datalad-gooey
- python314Packages.datalad-next

  :white_check_mark: 9 packages built:

- datalad (python313Packages.datalad)
- gitlab-art
- marge-bot
- packj
- python313Packages.heudiconv
- python313Packages.python-gitlab
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.python-gitlab

---

python313Packages.datalad-next
<pre>INFO     datalad.distribution.siblings:siblings.py:536 Configure additional publication dependency on &quot;store-storage&quot;
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/v6ylsc3nf34w6g6p6mv9akzwq8mcfvrn-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/v6ylsc3nf34w6g6p6mv9akzwq8mcfvrn-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/v6ylsc3nf34w6g6p6mv9akzwq8mcfvrn-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/v6ylsc3nf34w6g6p6mv9akzwq8mcfvrn-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_ria_postclone_noannex - AssertionError
= 1 failed, 308 passed, 47 skipped, 38 deselected, 2 warnings in 560.44s (0:09:20) =</pre>

python314Packages.datalad-next
<pre>INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/a5xinlzqw1d5cgv2hhiyjmi70x3v2ifm-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/a5xinlzqw1d5cgv2hhiyjmi70x3v2ifm-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/a5xinlzqw1d5cgv2hhiyjmi70x3v2ifm-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/a5xinlzqw1d5cgv2hhiyjmi70x3v2ifm-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

datalad_next/patches/tests/test_patched_ria_ora.py::test_push_url
  /build/source/datalad_next/patches/tests/test_patched_ria_ora.py:803: DeprecationWarning: pathlib.PurePath.as_uri() is deprecated and scheduled for removal in Python 3.19. Use pathlib.Path.as_uri().
    store_url = &quot;ria+{}&quot;.format(ppp_store.as_uri())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_ria_postclone_noannex - AssertionError
= 1 failed, 308 passed, 47 skipped, 38 deselected, 3 warnings in 537.82s (0:08:57) =</pre>

---

python313Packages.datalad-next
<pre>INFO     datalad.distribution.siblings:siblings.py:536 Configure additional publication dependency on &quot;store-storage&quot;
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/075rbwyl1hsn3r9sj3mdk731b8x80sig-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/075rbwyl1hsn3r9sj3mdk731b8x80sig-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/075rbwyl1hsn3r9sj3mdk731b8x80sig-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/075rbwyl1hsn3r9sj3mdk731b8x80sig-python3.13-datalad-1.3.4/lib/python3.13/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_ria_postclone_noannex - AssertionError
= 1 failed, 308 passed, 47 skipped, 38 deselected, 2 warnings in 346.86s (0:05:46) =</pre>

python314Packages.datalad-next
<pre>INFO     datalad:log.py:436 Refresh progress bars
INFO     datalad:log.py:436 Clear progress bars
INFO     datalad:log.py:436 Refresh progress bars
=============================== warnings summary ===============================
../../nix/store/c5chdxizv0ban9l6cpbxi47fakvwah7b-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23
  /nix/store/c5chdxizv0ban9l6cpbxi47fakvwah7b-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/distributed/tests/test_create_sibling_gitea.py:23: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(retries=3, only_on=[requests.exceptions.HTTPError])

../../nix/store/c5chdxizv0ban9l6cpbxi47fakvwah7b-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106
  /nix/store/c5chdxizv0ban9l6cpbxi47fakvwah7b-python3.14-datalad-1.3.4/lib/python3.14/site-packages/datalad/core/distributed/tests/test_push.py:106: PytestUnknownMarkWarning: Unknown pytest.mark.ai_generated - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.ai_generated

datalad_next/patches/tests/test_patched_ria_ora.py::test_push_url
  /build/source/datalad_next/patches/tests/test_patched_ria_ora.py:803: DeprecationWarning: pathlib.PurePath.as_uri() is deprecated and scheduled for removal in Python 3.19. Use pathlib.Path.as_uri().
    store_url = &quot;ria+{}&quot;.format(ppp_store.as_uri())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED datalad_next/patches/tests/test_patched_ria_ora.py::test_ria_postclone_noannex - AssertionError
= 1 failed, 308 passed, 47 skipped, 38 deselected, 3 warnings in 461.44s (0:07:41) =</pre>

---

python313Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 329.83s (0:05:29) ==========</pre>

python314Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 314.73s (0:05:14) ==========</pre>

---

python313Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 318.74s (0:05:18) ==========</pre>

python314Packages.datalad-next
<pre>ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_delete - _queue.Empty
ERROR datalad_next/url_operations/tests/test_file.py::test_file_url_upload_errors - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_custom_http_headers_via_config - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_size_less_progress_reporting - _queue.Empty
ERROR datalad_next/url_operations/tests/test_http.py::test_header_adding - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_download - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_from_stdin - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_url_upload_timeout - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_check_return_code - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_stat - _queue.Empty
ERROR datalad_next/url_operations/tests/test_ssh.py::test_ssh_delete - _queue.Empty
ERROR datalad_next/utils/tests/test_deprecated.py::test_deprecated - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_multihash - _queue.Empty
ERROR datalad_next/utils/tests/test_multihash.py::test_noophash - _queue.Empty
ERROR datalad_next/utils/tests/test_paramdictator.py::test_paramdictator - _queue.Empty
ERROR datalad_next/utils/tests/test_parse_www_authenticate.py::test_parse_www_authenticate - _queue.Empty
ERROR datalad_next/utils/tests/test_patch.py::test_patched_env - _queue.Empty
========== 38 deselected, 2 warnings, 356 errors in 314.10s (0:05:14) ==========</pre>
