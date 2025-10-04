From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpccm: 23.11.0 -> 25.9.0
Date: Sat, 04 Oct 2025 01:59:58 +0000
Message-ID: <437956.r3301435236@nixpkgs.nixlore.dev>
In-Reply-To: <437956@nixpkgs.nixlore.dev>
References: <437956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437956#pullrequestreview-3301435236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
Traceback (most recent call last):
  File "/nix/store/psj08x1aky1a3hkjj776wqvy9qy961xx-python3.13-hpccm-25.3.0/bin/.hpccm-wrapped", line 6, in <module>
    from hpccm.cli import main
  File "/nix/store/psj08x1aky1a3hkjj776wqvy9qy961xx-python3.13-hpccm-25.3.0/lib/python3.13/site-packages/hpccm/__init__.py", line 25, in <module>
    from hpccm.Stage import Stage
  File "/nix/store/psj08x1aky1a3hkjj776wqvy9qy961xx-python3.13-hpccm-25.3.0/lib/python3.13/site-packages/hpccm/Stage.py", line 25, in <module>
    import hpccm.config
  File "/nix/store/psj08x1aky1a3hkjj776wqvy9qy961xx-python3.13-hpccm-25.3.0/lib/python3.13/site-packages/hpccm/config.py", line 25, in <module>
    from packaging.version import Version
ModuleNotFoundError: No module named 'packaging'
```
