From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zeroad
Date: Wed, 25 Feb 2026 01:16:47 +0000
Message-ID: <493870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493870
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

nix build .#zeroad 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ nix build .#zeroad             
error: builder for '/nix/store/q337whyqkp48zq4ppacrf5qcixzn9xxn-0ad-0.27.1.drv' failed with exit code 2;
       last 25 log lines:
       > TerrainTextureEntry.cpp
       > TerrainTextureManager.cpp
       > TerritoryBoundary.cpp
       > TerritoryTexture.cpp
       > TextRenderer.cpp
       > Texture.cpp
       > Texture.cpp
       > Texture.cpp
       > TextureConverter.cpp
       > TextureManager.cpp
       > TexturedLineRData.cpp
       > TimeManager.cpp
       > Unit.cpp
       > UnitAnimation.cpp
       > UnitManager.cpp
       > Utilities.cpp
       > VMA.cpp
       > VertexArray.cpp
       > VertexBuffer.cpp
       > VertexBufferManager.cpp
       > WaterManager.cpp
       > mikktspace.cpp
       > precompiled.cpp
       > weldmesh.cpp
       > Linking graphics
       For full logs, run 'nix log /nix/store/q337whyqkp48zq4ppacrf5qcixzn9xxn-0ad-0.27.1.drv'.
error: 1 dependencies of derivation '/nix/store/9rvrfb9gpl4ply3bvbb072k1qhrn5d15-zeroad-0.27.1.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.3-cachyos, NixOS, 26.05 (Yarara), 26.05.19700101.dirty`




### Notify maintainers

@chvp



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493870
