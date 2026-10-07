From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: enable __structuredAttrs
Date: Wed, 07 Oct 2026 13:09:39 +0000
Message-ID: <571136.c6038627142@nixpkgs.nixlore.dev>
In-Reply-To: <571136@nixpkgs.nixlore.dev>
References: <571136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571136#issuecomment-6038627142
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. ~~The darwin failure does not look related.~~ It fails with a permission error for openssl:
```
  idmail>     Tailwind failed
  idmail> OpenSSL configuration error:
  idmail> 8342905216:error:02001001:system library:fopen:Operation not permitted:../deps/openssl/openssl/crypto/bio/bss_file.c:69:fopen('/System/Library/OpenSSL//openssl.cnf','rb')
  idmail> 8342905216:error:2006D002:BIO routines:BIO_new_file:system lib:../deps/openssl/openssl/crypto/bio/bss_file.c:78:
  idmail> 8342905216:error:0E078002:configuration file routines:def_load:system lib:../deps/openssl/openssl/crypto/conf/conf_def.c:170:
```
(that's the only error I see anyway)

Hydra built it fine recently though. Maybe the actions runner setup?
