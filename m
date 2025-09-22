From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spral: 2025.05.20 -> 2025.09.18
Date: Mon, 22 Sep 2025 16:27:20 +0000
Message-ID: <445150.c3320037057@nixpkgs.nixlore.dev>
In-Reply-To: <445150@nixpkgs.nixlore.dev>
References: <445150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445150#issuecomment-3320037057
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dipy:
```
FAILED: [code=1] dipy/denoise/enhancement_kernel.cpython-312-x86_64-linux-gnu.so.p/enhancement_kernel.c 
/nix/store/xq7yaqgmkdw5nhpmn2bhr71g4q4cp9wl-python3.12-cython-3.1.2/bin/cython -3 --fast-fail --warning-errors --output-file dipy/denoise/enhancement_kernel.cpython-312-x86_64-linux-gnu.so.p/enhancement_kernel.c --include-dir /build/source/.mesonpy-dsfyv0tx/dipy ../dipy/denoise/enhancement_kernel.pyx

Error compiling Cython file:
------------------------------------------------------------
...
        rng = np.random.default_rng()

        if isinstance(orientations, Sphere):
            # use the sphere defined by the user
            sphere = orientations
        elif isinstance(orientations, (int, long, float)):
                                            ^
------------------------------------------------------------

/build/source/dipy/denoise/enhancement_kernel.pyx:81:44: undeclared name not builtin: long
```

expliot:
```
python3.13-cmd2> Executing pythonRuntimeDepsCheck
python3.13-cmd2> Checking runtime dependencies for cmd2-1.5.0-py3-none-any.whl
python3.13-cmd2>   - attrs not installed
python3.13-cmd2>   - colorama not installed
```
(this seems to be a broken version overide)
