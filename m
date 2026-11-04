From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.llama-index-core: bundle punkt_tab and tiktoken encodings
Date: Wed, 04 Nov 2026 13:23:12 +0000
Message-ID: <579724.rc4468032966@nixpkgs.nixlore.dev>
In-Reply-To: <579724.patch.163c44838f34@nixpkgs.nixlore.dev>
References: <579724@nixpkgs.nixlore.dev> <579724.patch.163c44838f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579724#discussion_r4468032966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
> @@ -80,85 +81,90 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "tests/base/llms/test_types.py::test_document_block_amerge"
> +    "tests/base/llms/test_types.py::test_document_block_asplit"
> +    "tests/base/llms/test_types.py::test_document_block_atruncate"
> +    "tests/base/llms/test_types.py::test_document_block_format"
> +    "tests/base/llms/test_types.py::test_document_block_from_b64"
> +    "tests/base/llms/test_types.py::test_document_block_from_bytes"
> +    "tests/base/llms/test_types.py::test_document_block_from_path"
> +    "tests/base/llms/test_types.py::test_document_block_from_url"

We should just ignore test_types.py completely.

Also this commit message is missing that dependencies and other things are cleaned up.
