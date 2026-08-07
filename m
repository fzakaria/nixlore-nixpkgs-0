From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyspeak: init at 0.8.0
Date: Fri, 07 Aug 2026 21:06:40 +0000
Message-ID: <538487.c5221999174@nixpkgs.nixlore.dev>
In-Reply-To: <538487@nixpkgs.nixlore.dev>
References: <538487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538487#issuecomment-5221999174
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/0m7h3cr7jbdk5f1xcfkcnlns4hg1kqc4-python3.14-easyspeak-0.8.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/d7mn54kcqxz3arvkhzyark63kp05ivmi-python3.14-easyspeak-0.8.0
         /nix/store/rgcnpfc23bpi3yaw9id1qq2pfjqip4iv-python3.14-easyspeak-0.8.0-dist
       Last 25 log lines:
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > Traceback (most recent call last):
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 407, in from_name
       >     return next(iter(cls.discover(name=name)))
       > StopIteration
       >
       > During handling of the above exception, another exception occurred:
       >
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >     from importlib.metadata import version; import sys; print(version(sys.argv[1]))
       >                                                               ~~~~~~~^^^^^^^^^^^^^
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 987, in version
       >     return distribution(distribution_name).version
       >            ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 960, in distribution
       >     return Distribution.from_name(distribution_name)
       >            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/metadata/__init__.py", line 409, in from_name
       >     raise PackageNotFoundError(name)
       > importlib.metadata.PackageNotFoundError: No package metadata was found for easyspeak
```
Probably something related to recent python changes
