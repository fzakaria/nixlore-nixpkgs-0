From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yajl: add bin & dev outputs
Date: Mon, 26 Jan 2026 20:01:01 +0000
Message-ID: <482332.c3801492811@nixpkgs.nixlore.dev>
In-Reply-To: <482332@nixpkgs.nixlore.dev>
References: <482332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482332#issuecomment-3801492811
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482332 --package kore --package nginxModules.modsecurity --package kraft --package libmodsecurity --package python3.pkgs.ijson --package gnome-boxes --package kcat --package python3.pkgs.jsonslicer --package jftui --package collectd --package luastatus --package grive2 --package crun --package mudlet --package libguestfs --package io --package xen --package kodi --package i3`
Commit: `d1a0864f6944c2b0bcc44d72a649e286796edc05`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- kore

  :white_check_mark: 10 packages built:

- i3
- kcat
- kraft
- libmodsecurity
- libmodsecurity.dev (libmodsecurity.dev.dev)
- nginxModules.modsecurity.src
- python3.pkgs.ijson
- python3.pkgs.ijson.dist (python3.pkgs.ijson.dist.dist)
- python3.pkgs.jsonslicer
- python3.pkgs.jsonslicer.dist (python3.pkgs.jsonslicer.dist.dist)

---

Error logs: `x86_64-darwin`

kore
<pre>src/curl.c:107:2: error: call to &#x27;Wcurl_multi_setopt_err_long&#x27; declared with &#x27;warning&#x27; attribute: curl_multi_setopt expects a long argument [-Werror,-Wattribute-warning]
  107 |         curl_multi_setopt(multi, CURLMOPT_MAXCONNECTS, 500);
      |         ^
/nix/store/k4vydyjfpc7j04dldqlmnc688xfzjlvv-curl-8.17.0-dev/include/curl/typecheck-gcc.h:201:13: note: expanded from macro &#x27;curl_multi_setopt&#x27;
  201 |             Wcurl_multi_setopt_err_long();                              \
      |             ^
src/curl.c:163:2: error: call to &#x27;Wcurl_easy_setopt_err_long&#x27; declared with &#x27;warning&#x27; attribute: curl_easy_setopt expects a long argument [-Werror,-Wattribute-warning]
  163 |         curl_easy_setopt(handle, CURLOPT_NOSIGNAL, 1);
      |         ^
/nix/store/k4vydyjfpc7j04dldqlmnc688xfzjlvv-curl-8.17.0-dev/include/curl/typecheck-gcc.h:50:15: note: expanded from macro &#x27;curl_easy_setopt&#x27;
   50 |               Wcurl_easy_setopt_err_long();                             \
      |               ^
src/curl.c:166:2: error: call to &#x27;Wcurl_easy_setopt_err_long&#x27; declared with &#x27;warning&#x27; attribute: curl_easy_setopt expects a long argument [-Werror,-Wattribute-warning]
  166 |         curl_easy_setopt(handle, CURLOPT_TIMEOUT, kore_curl_timeout);
      |         ^
/nix/store/k4vydyjfpc7j04dldqlmnc688xfzjlvv-curl-8.17.0-dev/include/curl/typecheck-gcc.h:50:15: note: expanded from macro &#x27;curl_easy_setopt&#x27;
   50 |               Wcurl_easy_setopt_err_long();                             \
      |               ^
3 errors generated.
make: *** [Makefile:278: obj/curl.o] Error 1</pre>
