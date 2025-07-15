From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: obico-server ("the sphagetti detective")
Date: Tue, 15 Jul 2025 02:10:02 +0000
Message-ID: <425263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425263
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obico server allows the user to self-host a centralized AI system for their 3D printers, making it easy to automatically check on print status, and have the AI deployment detect and abort failing prints.

As of this writing, the product is licensed AGPL v3.

The code for `obico-server` can be found [here](https://github.com/TheSpaghettiDetective/obico-server). Unfortunately, it uses Docker as its principle deployment mechanism. _Fortunately_, the application core doesn't look all that complicated. It appears to be a yarn package for the frontend, with the backend being written in Python. It looks to me like most deps already exist in nixpkgs, so it shouldn't be too much of an undertaking.

Upstream's homepage is available [here](https://www.obico.io/).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425263
