From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.js=5Fof=5Focaml:_6.2.0_=E2=86=92_?= =?utf-8?q?6.3.2?=
Date: Fri, 20 Feb 2026 10:05:12 +0000
Message-ID: <492245.c3932808343@nixpkgs.nixlore.dev>
In-Reply-To: <492245@nixpkgs.nixlore.dev>
References: <492245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492245#issuecomment-3932808343
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably need to hold this off until the cmdliner 2 bump hits master https://nixpkgs-tracker.ocfox.me/?pr=484655

```
┃        > File "compiler/lib-cmdline/arg.ml", line 42, characters 20-41:
┃        > 42 |     Ok (List.map ~f:Arg.Completion.string l)
┃        >                          ^^^^^^^^^^^^^^^^^^^^^
┃        > Error: Unbound module Arg.Completion
```

https://github.com/ocsigen/js_of_ocaml/blob/6.3.2/js_of_ocaml-compiler.opam#L22
