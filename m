From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reinkpy: init at 2.240918.1-unstable-2026-10-20
Date: Fri, 09 May 2025 18:52:59 +0000
Message-ID: <405652.c2867613313@nixpkgs.nixlore.dev>
In-Reply-To: <405652@nixpkgs.nixlore.dev>
References: <405652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405652#issuecomment-2867613313
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting the following error:
```py
WARNING reinkpy.usb      No module named 'usb'
WARNING reinkpy.zeroconf No module named 'zeroconf'
Traceback (most recent call last):
  File "<python-input-4>", line 2, in <module>
    for p in reinkpy.Device.find(): print(p)
             ~~~~~~~~~~~~~~~~~~~^^
  File "/home/sigmanificient/.cache/nixpkgs-review/pr-405652-1/results/python313Packages.reinkpy-x86_64-linux/lib/python3.13/site-packages/reinkpy/__init__.py", line 81, in find
    res = [d for c in cls.__subclasses__() for d in c.ifind(timeout=timeout)]
                                                    ~~~~~~~^^^^^^^^^^^^^^^^^
  File "/home/sigmanificient/.cache/nixpkgs-review/pr-405652-1/results/python313Packages.reinkpy-x86_64-linux/lib/python3.13/site-packages/reinkpy/__init__.py", line 135, in ifind
    from .zeroconf import find
  File "/home/sigmanificient/.cache/nixpkgs-review/pr-405652-1/results/python313Packages.reinkpy-x86_64-linux/lib/python3.13/site-packages/reinkpy/zeroconf.py", line 21, in <module>
    class Browser:
    ...<24 lines>...
                    d.pop(a, None)
  File "/home/sigmanificient/.cache/nixpkgs-review/pr-405652-1/results/python313Packages.reinkpy-x86_64-linux/lib/python3.13/site-packages/reinkpy/zeroconf.py", line 35, in Browser
    def on_change(self, zeroconf: Zeroconf, service_type: str, name: str,
                                  ^^^^^^^^
NameError: name 'Zeroconf' is not defined
```
