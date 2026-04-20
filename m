From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] garage_2: 2.2.0 -> 2.3.0
Date: Mon, 20 Apr 2026 18:01:47 +0000
Message-ID: <511762.c4283149683@nixpkgs.nixlore.dev>
In-Reply-To: <511762@nixpkgs.nixlore.dev>
References: <511762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511762#issuecomment-4283149683
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511762`
Commit: [`3414965bd5239b136dab07cce6b8c817beb0a2fe`](https://github.com/NixOS/nixpkgs/commit/3414965bd5239b136dab07cce6b8c817beb0a2fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3414965bd5239b136dab07cce6b8c817beb0a2fe..pull/511762/head))
Merge: [`6975c71c0e8bd6f7dd37aab2b5c8edc81920f2c5`](https://github.com/NixOS/nixpkgs/commit/6975c71c0e8bd6f7dd37aab2b5c8edc81920f2c5)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24673673592

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511762-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/z1270xz8nfpp7rd29k8vq41brmzkqwl2-garage-1.3.1 \
  /nix/store/ps41slphb0l7p15653yxsg7l7f69jp5c-garage-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511762-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/w84hnd0g2374h1w3dmy6sga494md3db4-garage-1.3.1 \
  /nix/store/sv75c4jdlxw2afpdypsrq9zniv8cx898-garage-2.3.0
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

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 133.54s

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

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 5026.84s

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

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 126.16s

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

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4908.18s

error: test failed, to rerun pass `--test integration`</pre>
