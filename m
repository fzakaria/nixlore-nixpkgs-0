From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.odc-geo: 0.5.0 -> 0.5.1
Date: Sun, 22 Mar 2026 17:13:41 +0000
Message-ID: <500241.c4106618460@nixpkgs.nixlore.dev>
In-Reply-To: <500241@nixpkgs.nixlore.dev>
References: <500241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500241#issuecomment-4106618460
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500241`
Commit: [`588d1c4cd112d6c40101c03c9b842ef97ee13f30`](https://github.com/NixOS/nixpkgs/commit/588d1c4cd112d6c40101c03c9b842ef97ee13f30) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/588d1c4cd112d6c40101c03c9b842ef97ee13f30..pull/500241/head))
Merge: [`46a93b80b589c9c45c70437dcb83b78186082252`](https://github.com/NixOS/nixpkgs/commit/46a93b80b589c9c45c70437dcb83b78186082252)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/23407435510

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 4 packages built:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist

---

Error logs: `x86_64-linux`

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 7.53s ==================</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 3.52s ==================</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 4 packages built:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist

---

Error logs: `aarch64-linux`

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 3.75s ==================</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name resolution&gt;

/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno -3] Temporary failure in name ...
================= 130 passed, 2 deselected, 2 errors in 2.87s ==================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist

  :white_check_mark: 4 packages built:

- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist

---

Error logs: `aarch64-darwin`

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provided, or not known&gt;

/nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
================= 130 passed, 2 deselected, 2 errors in 3.62s ==================</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provided, or not known&gt;

/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
================= 130 passed, 2 deselected, 2 errors in 2.10s ==================</pre>
