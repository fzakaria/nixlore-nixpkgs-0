From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sigrok: fix build with swig 4.4
Date: Sat, 23 May 2026 15:54:31 +0000
Message-ID: <523371.r4351027956@nixpkgs.nixlore.dev>
In-Reply-To: <523371@nixpkgs.nixlore.dev>
References: <523371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523371#pullrequestreview-4351027956
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> sigrok/core/classes_wrap.cpp: In function ‘int SWIG_mod_exec(PyObject*)’:
sigrok/core/classes_wrap.cpp:62618:12: error: cannot convert ‘std::nullptr_t’ to ‘int’ in return
62618 |     return nullptr;
      |            ^~~~~~~
error: command '/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++' failed with exit code 1
make[1]: *** [Makefile:6111: bindings/python/timestamp] Error 1
make: *** [Makefile:2288: all] Error 2
e

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
