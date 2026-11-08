From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jiratui: 1.12.0 -> 1.18.0
Date: Sun, 08 Nov 2026 01:53:13 +0000
Message-ID: <584766.c6715855042@nixpkgs.nixlore.dev>
In-Reply-To: <584766@nixpkgs.nixlore.dev>
References: <584766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584766#issuecomment-6715855042
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584766`
Commit: `2559ddbfa1826ba6f7d45499c18d91074309d4ee`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jiratui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jiratui

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- jiratui

---

jiratui
<pre>                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/jiratui/actions/keys.py&quot;, line 23, in _load_keybindings_style_from_configuration_file
    config_file = _get_config_file()
  File &quot;{{storeDir}}/lib/python3.14/site-packages/jiratui/actions/keys.py&quot;, line 15, in _get_config_file
    conf_file = get_config_file()
  File &quot;{{storeDir}}/lib/python3.14/site-packages/jiratui/files.py&quot;, line 46, in get_config_file
    return get_config_directory() / &#x27;config.yaml&#x27;
           ~~~~~~~~~~~~~~~~~~~~^^
  File &quot;{{storeDir}}/lib/python3.14/site-packages/jiratui/files.py&quot;, line 28, in get_config_directory
    return _jiratui_directory(xdg_config_home())
  File &quot;{{storeDir}}/lib/python3.14/site-packages/jiratui/files.py&quot;, line 18, in _jiratui_directory
    directory.mkdir(exist_ok=True, parents=True)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1015, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;{{storeDir}}/lib/python3.14/pathlib/__init__.py&quot;, line 1011, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted: &#x27;/var/empty/.config&#x27;</pre>
