From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bqplot: 0.12.46 -> 0.13.1
Date: Tue, 28 Jul 2026 20:38:56 +0000
Message-ID: <546811.c5109425262@nixpkgs.nixlore.dev>
In-Reply-To: <546811@nixpkgs.nixlore.dev>
References: <546811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546811#issuecomment-5109425262
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using
```shell
nix-shell -p '(import ./. {}).python3.withPackages (ps: [ ps.bqplot ps.jupyterlab ])' --run 'jupyter lab'
```

and

```python
import numpy as np
import bqplot.pyplot as plt
fig = plt.figure(title='render-test')
x = np.linspace(0, 10, 60)
plt.plot(x, np.sin(x))
plt.scatter(x, np.cos(x))
fig
```
