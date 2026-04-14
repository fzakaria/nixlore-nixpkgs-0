From: "TureBentzin" <TureBentzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mitmproxy: 12.2.1 -> 12.2.2
Date: Tue, 14 Apr 2026 07:53:02 +0000
Message-ID: <509538.r4104244635@nixpkgs.nixlore.dev>
In-Reply-To: <509538@nixpkgs.nixlore.dev>
References: <509538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509538#pullrequestreview-4104244635
X-GitHub-Login: TureBentzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[nix-shell:~/.cache/nixpkgs-review/pr-509538]$ mitmproxy
Traceback (most recent call last):
  File "/nix/store/9sg43wnzdfx8600j22jqyiyxi3kcqdix-python3.13-mitmproxy-12.2.2/bin/.mitmproxy-wrapped", line 6, in <module>
    from mitmproxy.tools.main import mitmproxy
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/tools/main.py", line 15, in <module>
    from mitmproxy import master
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/master.py", line 5, in <module>
    from .addons import termlog
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/addons/__init__.py", line 4, in <module>
    from mitmproxy.addons import blocklist
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/addons/blocklist.py", line 6, in <module>
    from mitmproxy import flowfilter
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/flowfilter.py", line 47, in <module>
    from mitmproxy import dns
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/dns.py", line 17, in <module>
    from mitmproxy import flow
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/flow.py", line 12, in <module>
    from mitmproxy import connection
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/connection.py", line 12, in <module>
    from mitmproxy import certs
  File "/nix/store/8gmrcj5s32a3w9l127lminnd34q2akr4-python3.14-mitmproxy-12.2.2/lib/python3.14/site-packages/mitmproxy/certs.py", line 16, in <module>
    import OpenSSL
  File "/nix/store/sl8427v9p6ywxq2irwl8h4hdgx8chz7b-python3.14-pyopenssl-25.3.0/lib/python3.14/site-packages/OpenSSL/__init__.py", line 8, in <module>
    from OpenSSL import SSL, crypto
  File "/nix/store/sl8427v9p6ywxq2irwl8h4hdgx8chz7b-python3.14-pyopenssl-25.3.0/lib/python3.14/site-packages/OpenSSL/SSL.py", line 15, in <module>
    from cryptography import x509
  File "/nix/store/nq4j7210q6jn3hn0q9dcqzrgiybzr4z5-python3.14-cryptography-46.0.5/lib/python3.14/site-packages/cryptography/x509/__init__.py", line 7, in <module>
    from cryptography.x509 import certificate_transparency, verification
  File "/nix/store/nq4j7210q6jn3hn0q9dcqzrgiybzr4z5-python3.14-cryptography-46.0.5/lib/python3.14/site-packages/cryptography/x509/certificate_transparency.py", line 8, in <module>
    from cryptography.hazmat.bindings._rust import x509 as rust_x509
ImportError: /nix/store/nq4j7210q6jn3hn0q9dcqzrgiybzr4z5-python3.14-cryptography-46.0.5/lib/python3.14/site-packages/cryptography/hazmat/bindings/_rust.abi3.so: undefined symbol: PyType_Freeze
```
The mitmproxy bin seems to no longer run out of the box.

I also compared the behavior to 12.2.1 where it ran fine.

Please let me know if that's a user inflicted error.
