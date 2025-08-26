From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioboto3: 15.0.0 -> 15.1.0
Date: Tue, 26 Aug 2025 10:00:59 +0000
Message-ID: <437029.c3223493190@nixpkgs.nixlore.dev>
In-Reply-To: <437029@nixpkgs.nixlore.dev>
References: <437029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437029#issuecomment-3223493190
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437029`
Commit: `4eae20718f7335f2a0f2a73fd9521d19edfc206b`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- instawow
- instawow.dist
- python312Packages.aiohttp-client-cache
- python312Packages.aiohttp-client-cache.dist
- python313Packages.aiohttp-client-cache
- python313Packages.aiohttp-client-cache.dist

  :white_check_mark: 36 packages built:

- python312Packages.aioboto3
- python312Packages.aioboto3.dist
- python312Packages.karton-asciimagic
- python312Packages.karton-asciimagic.dist
- python312Packages.karton-autoit-ripper
- python312Packages.karton-autoit-ripper.dist
- python312Packages.karton-classifier
- python312Packages.karton-classifier.dist
- python312Packages.karton-config-extractor
- python312Packages.karton-config-extractor.dist
- python312Packages.karton-core
- python312Packages.karton-core.dist
- python312Packages.karton-dashboard
- python312Packages.karton-dashboard.dist
- python312Packages.karton-mwdb-reporter
- python312Packages.karton-mwdb-reporter.dist
- python312Packages.karton-yaramatcher
- python312Packages.karton-yaramatcher.dist
- python313Packages.aioboto3
- python313Packages.aioboto3.dist
- python313Packages.karton-asciimagic
- python313Packages.karton-asciimagic.dist
- python313Packages.karton-autoit-ripper
- python313Packages.karton-autoit-ripper.dist
- python313Packages.karton-classifier
- python313Packages.karton-classifier.dist
- python313Packages.karton-config-extractor
- python313Packages.karton-config-extractor.dist
- python313Packages.karton-core
- python313Packages.karton-core.dist
- python313Packages.karton-dashboard
- python313Packages.karton-dashboard.dist
- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.karton-yaramatcher
- python313Packages.karton-yaramatcher.dist

---

Error logs: `x86_64-linux`

python312Packages.aiohttp-client-cache
<pre>FAILED test/unit/test_response.py::test_is_expired - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_is_expired__invalid - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_content_disposition - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_encoding - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_request_info - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__mixin_attributes - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__case_insensitive_multidict - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_links - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_history - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__empty_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__null_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__non_json_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__200 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__404 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_text - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_read - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_no_ops - Failed: async def functions are not natively supported.
=========== 219 failed, 123 passed, 94 skipped, 3 warnings in 1.11s ============</pre>

python313Packages.aiohttp-client-cache
<pre>FAILED test/unit/test_response.py::test_is_expired - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_is_expired__invalid - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_content_disposition - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_encoding - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_request_info - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__mixin_attributes - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_headers__case_insensitive_multidict - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_links - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_history - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__empty_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__null_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_json__non_json_content - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__200 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_raise_for_status__404 - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_text - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_read - Failed: async def functions are not natively supported.
FAILED test/unit/test_response.py::test_no_ops - Failed: async def functions are not natively supported.
=========== 219 failed, 123 passed, 94 skipped, 3 warnings in 1.13s ============</pre>
