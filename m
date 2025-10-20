From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: fix build with cmake4
Date: Mon, 20 Oct 2025 10:07:49 +0000
Message-ID: <453803.c3421385609@nixpkgs.nixlore.dev>
In-Reply-To: <453803@nixpkgs.nixlore.dev>
References: <453803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453803#issuecomment-3421385609
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453803`
Commit: [`991737f6e9845340ce6bdaccaa485fd36b5da656`](https://github.com/NixOS/nixpkgs/commit/991737f6e9845340ce6bdaccaa485fd36b5da656) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/991737f6e9845340ce6bdaccaa485fd36b5da656..pull/453803/head))
Merge: [`736d0bff972033a22bef3cd26383e467f0a4a623`](https://github.com/NixOS/nixpkgs/commit/736d0bff972033a22bef3cd26383e467f0a4a623)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18648476527

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xeus-cling

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xeus-cling

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- xeus-cling

---

Error logs: `x86_64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 96, in wrapper
    raise e
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 87, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 435, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 400, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 185, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/kbw6r94dzhdbq7nbj5bz0cwm8i46wzwp-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 704, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- xeus-cling

---

Error logs: `aarch64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 96, in wrapper
    raise e
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 87, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 435, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 400, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 185, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/xychd3lp0c2nyb9v8wvxwd0qw70rilha-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 704, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
