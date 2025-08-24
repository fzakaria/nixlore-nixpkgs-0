From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: allow enabling immich-machine-learning separately
Date: Sun, 24 Aug 2025 14:32:20 +0000
Message-ID: <436487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436487
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I'd like to use [remote machine learning inference](https://immich.app/docs/guides/remote-machine-learning/), running NixOS on the machine that's running the machine learning inference.

I request a way to enable just that component without enabling a whole Immich instance.

# Alternatives

```sh
# Doesn't read my NixOS's `nixpkgs.config.rocmSupport=true`, but I don't think Nixpkgs's onnxruntime supports it yet anyways
MACHINE_LEARNING_CACHE_FOLDER=~/immich-machine-learning-cache nix run nixpkgs#immich-machine-learning
```

---

Maintainer ping: @jvanbruegge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436487
