From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: mark as working on darwin
Date: Fri, 26 Sep 2025 12:12:32 +0000
Message-ID: <444550.c3338386507@nixpkgs.nixlore.dev>
In-Reply-To: <444550@nixpkgs.nixlore.dev>
References: <444550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444550#issuecomment-3338386507
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444550`
Commit: [`a24f7d229eaa025e3358472df1a30fce578339b4`](https://github.com/NixOS/nixpkgs/commit/a24f7d229eaa025e3358472df1a30fce578339b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a24f7d229eaa025e3358472df1a30fce578339b4..pull/444550/head))
Merge: [`efadf6f507780ccbb14857e0f0191786ff63d70d`](https://github.com/NixOS/nixpkgs/commit/efadf6f507780ccbb14857e0f0191786ff63d70d)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18037132143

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
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 96, in wrapper
    raise e
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 87, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 435, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 400, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 185, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/mppsqy838df0gmzslkgrf81gkjd270xg-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 704, in find_available_port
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
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 96, in wrapper
    raise e
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 87, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 435, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 400, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 185, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/ag7pl3r71mjz4vqyw6lxfanblijzdcvw-python3.13-jupyter-client-8.6.3/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 704, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
