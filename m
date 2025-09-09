From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.podman: 5.5.0 -> 5.6.0
Date: Tue, 09 Sep 2025 18:15:37 +0000
Message-ID: <441537.c3271794255@nixpkgs.nixlore.dev>
In-Reply-To: <441537@nixpkgs.nixlore.dev>
References: <441537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441537#issuecomment-3271794255
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441537`
Commit: `e57f0df5e3a4e69efa3897c3529b0050ed0c26eb`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- nitrokey-fido2-firmware
- pynitrokey (python313Packages.pynitrokey)
- pynitrokey.dist (python313Packages.pynitrokey.dist)
- python312Packages.pynitrokey
- python312Packages.pynitrokey.dist

  :white_check_mark: 12 packages built:

- glances
- glances.dist
- kolla
- kolla.dist
- python312Packages.nethsm
- python312Packages.nethsm.dist
- python312Packages.podman
- python312Packages.podman.dist
- python313Packages.nethsm
- python313Packages.nethsm.dist
- python313Packages.podman
- python313Packages.podman.dist

---

Error logs: `x86_64-linux`

pynitrokey
<pre>    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/bin/nitropy&quot;, line 5, in &lt;module&gt;
    from pynitrokey.cli import main
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py&quot;, line 18, in &lt;module&gt;
    from pynitrokey.cli.nethsm import nethsm
TypeError: type &#x27;Choice&#x27; is not subscriptable
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py&quot;, line 30, in &lt;module&gt;
    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type &#x27;Choice&#x27; is not subscriptable
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/bin/nitropy&quot;, line 5, in &lt;module&gt;
    from pynitrokey.cli import main
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/__init__.py&quot;, line 18, in &lt;module&gt;
    from pynitrokey.cli.nethsm import nethsm
  File &quot;/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/lib/python3.13/site-packages/pynitrokey/cli/nethsm.py&quot;, line 30, in &lt;module&gt;
    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type &#x27;Choice&#x27; is not subscriptable
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/k4p1wjflrbn4pj7vn5gy8wgqlllghlz0-python3.13-pynitrokey-0.10.0/share/bash-completion/completions/nitropy.bash&#x27; does not exist or has zero size</pre>

python312Packages.pynitrokey
<pre>    from pynitrokey.cli import main
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/__init__.py&quot;, line 18, in &lt;module&gt;
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/__init__.py&quot;, line 18, in &lt;module&gt;
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/__init__.py&quot;, line 18, in &lt;module&gt;
    from pynitrokey.cli.nethsm import nethsm
    from pynitrokey.cli.nethsm import nethsm
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/nethsm.py&quot;, line 30, in &lt;module&gt;
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/nethsm.py&quot;, line 30, in &lt;module&gt;
    from pynitrokey.cli.nethsm import nethsm
  File &quot;/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/lib/python3.12/site-packages/pynitrokey/cli/nethsm.py&quot;, line 30, in &lt;module&gt;
    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type &#x27;Choice&#x27; is not subscriptable
TypeError: type &#x27;Choice&#x27; is not subscriptable
    def make_enum_type(enum_cls: EnumMeta) -&gt; click.Choice[Enum]:
                                              ~~~~~~~~~~~~^^^^^^
TypeError: type &#x27;Choice&#x27; is not subscriptable
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/w2jgqayf8nnnqxsnzwpcrp8qy53hnkvm-python3.12-pynitrokey-0.10.0/share/bash-completion/completions/nitropy.bash&#x27; does not exist or has zero size</pre>
