From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.2.0 -> 2.3.0
Date: Mon, 20 Apr 2026 13:57:02 +0000
Message-ID: <510680.c4281386082@nixpkgs.nixlore.dev>
In-Reply-To: <510680@nixpkgs.nixlore.dev>
References: <510680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510680#issuecomment-4281386082
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510680`
Commit: [`1339fb9d7de2e2aa5b284b79e29955a171af5063`](https://github.com/NixOS/nixpkgs/commit/1339fb9d7de2e2aa5b284b79e29955a171af5063) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1339fb9d7de2e2aa5b284b79e29955a171af5063..pull/510680/head))
Merge: [`6d32b9961cf6c20ca68ee42653070eb36675561a`](https://github.com/NixOS/nixpkgs/commit/6d32b9961cf6c20ca68ee42653070eb36675561a)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24662702982

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510680-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/fcnzg4cdjlpbjriscwkd3cy2sfpz81jq-garage-1.3.1 \
  /nix/store/9zyhkkssl8877xc9il7h81k0x2qfyim7-garage-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510680-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/s3dfgxkq6x02w3kk9l0zj8kfab6kxj3g-garage-1.3.1 \
  /nix/store/nlfjp6f2h03dg49sxi8rykvd0wbvqfix-garage-2.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- garage (garage_1)
- garage_2

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- garage (garage_1)
- garage_2

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- garage (garage_1)
- garage_2

---

Error logs: `x86_64-darwin`

garage
<pre>    s3::objects::test_metadata
    s3::objects::test_precondition
    s3::objects::test_putobject
    s3::presigned::test_presigned_url
    s3::simple::test_simple
    s3::ssec::test_multipart_upload
    s3::ssec::test_ssec_object
    s3::streaming_signature::test_create_bucket_streaming
    s3::streaming_signature::test_put_website_streaming
    s3::streaming_signature::test_putobject_streaming
    s3::streaming_signature::test_putobject_streaming_unsigned_trailer
    s3::website::test_website
    s3::website::test_website_check_domain
    s3::website::test_website_object_not_found
    s3::website::test_website_puny
    s3::website::test_website_s3_api

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 132.28s

error: test failed, to rerun pass `--test integration`</pre>

garage_2
<pre>    s3::signature_encoding::test_signature_encoding
    s3::simple::test_simple
    s3::ssec::test_multipart_upload
    s3::ssec::test_ssec_object
    s3::streaming_signature::test_create_bucket_streaming
    s3::streaming_signature::test_put_website_streaming
    s3::streaming_signature::test_putobject_streaming
    s3::streaming_signature::test_putobject_streaming_unsigned_trailer
    s3::website::test_website
    s3::website::test_website_check_domain
    s3::website::test_website_invalid_redirect
    s3::website::test_website_object_not_found
    s3::website::test_website_puny
    s3::website::test_website_redirect
    s3::website::test_website_redirect_full_bucket
    s3::website::test_website_s3_api

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 5031.85s

error: test failed, to rerun pass `--test integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- garage (garage_1)
- garage_2

---

Error logs: `aarch64-darwin`

garage
<pre>    s3::objects::test_metadata
    s3::objects::test_precondition
    s3::objects::test_putobject
    s3::presigned::test_presigned_url
    s3::simple::test_simple
    s3::ssec::test_multipart_upload
    s3::ssec::test_ssec_object
    s3::streaming_signature::test_create_bucket_streaming
    s3::streaming_signature::test_put_website_streaming
    s3::streaming_signature::test_putobject_streaming
    s3::streaming_signature::test_putobject_streaming_unsigned_trailer
    s3::website::test_website
    s3::website::test_website_check_domain
    s3::website::test_website_object_not_found
    s3::website::test_website_puny
    s3::website::test_website_s3_api

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 125.73s

error: test failed, to rerun pass `--test integration`</pre>

garage_2
<pre>    s3::signature_encoding::test_signature_encoding
    s3::simple::test_simple
    s3::ssec::test_multipart_upload
    s3::ssec::test_ssec_object
    s3::streaming_signature::test_create_bucket_streaming
    s3::streaming_signature::test_put_website_streaming
    s3::streaming_signature::test_putobject_streaming
    s3::streaming_signature::test_putobject_streaming_unsigned_trailer
    s3::website::test_website
    s3::website::test_website_check_domain
    s3::website::test_website_invalid_redirect
    s3::website::test_website_object_not_found
    s3::website::test_website_puny
    s3::website::test_website_redirect
    s3::website::test_website_redirect_full_bucket
    s3::website::test_website_s3_api

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4904.31s

error: test failed, to rerun pass `--test integration`</pre>
