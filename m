From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mathics3: init at 10.0.1, python3Packages.mathics3-scanner: init at 10.0.1, python3Packages.timed-threads: init at 2.0.0
Date: Fri, 14 Nov 2025 00:50:45 +0000
Message-ID: <460470.c3530347720@nixpkgs.nixlore.dev>
In-Reply-To: <460470@nixpkgs.nixlore.dev>
References: <460470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460470#issuecomment-3530347720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> github sources are usually preferred if possible

The GitHub source has some issues, I'm not sure why.
```
$ ./result/bin/mathics
Traceback (most recent call last):
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/bin/.mathics-wrapped", line 6, in <module>
    from mathics.__main__ import main
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/__main__.py", line 27, in <module>
    from mathics.builtin.trace import TraceBuiltins, traced_apply_function
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/builtin/trace.py", line 29, in <module>
    from mathics.core.builtin import Builtin, Predefined
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/core/builtin.py", line 32, in <module>
    import mathics.core.parser.operators
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/core/parser/__init__.py", line 21, in <module>
    from mathics.core.parser.operators import all_operator_names
  File "/nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/core/parser/operators.py", line 25, in <module>
    assert osp.exists(
           ~~~~~~~~~~^
        operator_tables_path
        ^^^^^^^^^^^^^^^^^^^^
    ), f"Internal error: Mathics3 Operator information are missing; expected to be in {operator_tables_path}"
    ^
AssertionError: Internal error: Mathics3 Operator information are missing; expected to be in /nix/store/yqpa98853280s4r0vsmwjspcqb0zk36x-mathics3-9.0.0/lib/python3.13/site-packages/mathics/data/operator-tables.json
```
