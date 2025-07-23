From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Wed, 23 Jul 2025 15:09:08 +0000
Message-ID: <427772.c3109047255@nixpkgs.nixlore.dev>
In-Reply-To: <427772@nixpkgs.nixlore.dev>
References: <427772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427772#issuecomment-3109047255
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guyc@guyc:~/nixpkgs$ ./result/bin/bwm
Traceback (most recent call last):
  File "/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/bin/.bwm-wrapped", line 6, in <module>
    from bwm.__main__ import main
  File "/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/lib/python3.13/site-packages/bwm/__init__.py", line 35, in <module>
    dmenu_err(f"{' or '.join([shlex.split(i)[0] for i in clips])} needed for clipboard support")
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/lib/python3.13/site-packages/bwm/menu.py", line 86, in dmenu_err
    return dmenu_select(len(prompt.splitlines()), "Error", inp=prompt)
  File "/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/lib/python3.13/site-packages/bwm/menu.py", line 68, in dmenu_select
    cmd = dmenu_cmd(num_lines, prompt)
  File "/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/lib/python3.13/site-packages/bwm/menu.py", line 24, in dmenu_cmd
    command = shlex.split(bwm.CONF.get('dmenu', 'dmenu_command', fallback='dmenu'))
                          ^^^^^^^^
AttributeError: partially initialized module 'bwm' from '/nix/store/p7kfgry9xw3iggqcrc69rif0haka1rc3-bitwarden-menu-0.4.5/lib/python3.13/site-packages/bwm/__init__.py' has no attribute 'CONF' (most likely due to a circular import)
