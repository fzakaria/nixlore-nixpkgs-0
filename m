From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyhanko-cli: 0.2.0 -> 0.2.1
Date: Tue, 02 Dec 2025 14:25:07 +0000
Message-ID: <464901.c3602322138@nixpkgs.nixlore.dev>
In-Reply-To: <464901@nixpkgs.nixlore.dev>
References: <464901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464901#issuecomment-3602322138
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464901`
Commit: [`ca7005ed24f6c94fd8f98126dc57bb1bee086d9d`](https://github.com/NixOS/nixpkgs/commit/ca7005ed24f6c94fd8f98126dc57bb1bee086d9d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca7005ed24f6c94fd8f98126dc57bb1bee086d9d..pull/464901/head))
Merge: [`97642b1733ed1acb60ad56d6e3f8b03d535839bd`](https://github.com/NixOS/nixpkgs/commit/97642b1733ed1acb60ad56d6e3f8b03d535839bd)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19861349675

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- pyhanko-cli
- pyhanko-cli.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyhanko
<pre>FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[cyclic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[dtd.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external_file.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[quadratic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple-ns.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb2.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmp-with-harmless-entity.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_pades.py::test_pades_dss_content - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_trusted_list.py::test_bootstrap_signers[True] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers[False] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_with_populated_cache - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_retry - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_fail - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_outage - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_lotl - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_selective_lotl - PermissionError: [Errno 1] Operation not permitted
=== 19 failed, 1651 passed, 101 skipped, 57 deselected in 353.59s (0:05:53) ====</pre>

python313Packages.pyhanko
<pre>FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[cyclic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[dtd.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external_file.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[quadratic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple-ns.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb2.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmp-with-harmless-entity.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_pades.py::test_pades_dss_content - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_trusted_list.py::test_bootstrap_signers[True] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers[False] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_with_populated_cache - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_retry - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_fail - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_outage - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_lotl - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_selective_lotl - PermissionError: [Errno 1] Operation not permitted
=== 19 failed, 1651 passed, 101 skipped, 57 deselected in 346.58s (0:05:46) ====</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- pyhanko-cli
- pyhanko-cli.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyhanko
<pre>FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[cyclic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[dtd.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external_file.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[quadratic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple-ns.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb2.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmp-with-harmless-entity.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_pades.py::test_pades_dss_content - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_trusted_list.py::test_bootstrap_signers[True] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers[False] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_with_populated_cache - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_retry - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_fail - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_outage - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_lotl - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_selective_lotl - PermissionError: [Errno 1] Operation not permitted
=== 19 failed, 1651 passed, 101 skipped, 57 deselected in 168.53s (0:02:48) ====</pre>

python313Packages.pyhanko
<pre>FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[cyclic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[dtd.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external_file.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[external.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[quadratic.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple-ns.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[simple.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmlbomb2.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_diff_analysis.py::test_dangerous_xml_metadata_manipulation[xmp-with-harmless-entity.xml] - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_pades.py::test_pades_dss_content - OSError: One or more parameters passed to a function were not valid.
FAILED tests/test_trusted_list.py::test_bootstrap_signers[True] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers[False] - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_with_populated_cache - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_retry - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_fail - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_bootstrap_signers_request_outage - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_lotl - PermissionError: [Errno 1] Operation not permitted
FAILED tests/test_trusted_list.py::test_parse_services_from_real_tl_via_selective_lotl - PermissionError: [Errno 1] Operation not permitted
=== 19 failed, 1651 passed, 101 skipped, 57 deselected in 168.51s (0:02:48) ====</pre>
