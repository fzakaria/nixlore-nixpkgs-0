From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage_2: 2.2.0 -> 2.3.0
Date: Sat, 18 Apr 2026 18:29:01 +0000
Message-ID: <510680.c4274320569@nixpkgs.nixlore.dev>
In-Reply-To: <510680@nixpkgs.nixlore.dev>
References: <510680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510680#issuecomment-4274320569
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510680`
Commit: [`81f2c23c8acc7e5d158b3c9657b677a1da664c2f`](https://github.com/NixOS/nixpkgs/commit/81f2c23c8acc7e5d158b3c9657b677a1da664c2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81f2c23c8acc7e5d158b3c9657b677a1da664c2f..pull/510680/head))
Merge: [`f8c8c079f4f38a134dd17b01b2ac40aecf970df3`](https://github.com/NixOS/nixpkgs/commit/f8c8c079f4f38a134dd17b01b2ac40aecf970df3)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24608305179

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
  /nix/store/pbcww27b8ycz8ki9ym03plyk9sxk2r0a-garage-2.3.0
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
  /nix/store/1w2vv7zl98dl0cxw13lr02wxxd9mxyxi-garage-2.3.0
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

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 131.26s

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

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 5051.21s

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

test result: FAILED. 0 passed; 35 failed; 2 ignored; 0 measured; 0 filtered out; finished in 125.08s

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

test result: FAILED. 0 passed; 39 failed; 2 ignored; 0 measured; 0 filtered out; finished in 4919.92s

error: test failed, to rerun pass `--test integration`</pre>
