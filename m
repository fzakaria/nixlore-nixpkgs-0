From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.datatable: unstable-2022-12-15 -> 1.1.0
Date: Mon, 17 Nov 2025 03:32:31 +0000
Message-ID: <462456.c3539815038@nixpkgs.nixlore.dev>
In-Reply-To: <462456@nixpkgs.nixlore.dev>
References: <462456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462456#issuecomment-3539815038
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to disable this package on 3.13 and up.

```
       > +==== ERRORS & WARNINGS ========
       > |
       > | src/core/python/obj.cc: In member function ‘std::size_t py::_obj::get_sizeof() const’:
       > | src/core/python/obj.cc:1194:10: error: ‘_PySys_GetSizeOf’ was not declared in this scope
       > |  1194 |   return _PySys_GetSizeOf(v);
       > |       |          ^~~~~~~~~~~~~~~~
       > |
       > +===============================
       > Error compiling _datatable
       >
       >
```
