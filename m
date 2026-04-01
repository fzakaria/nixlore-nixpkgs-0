From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 146.0.7680.164-1 -> 146.0.7680.177-1
Date: Wed, 01 Apr 2026 19:20:07 +0000
Message-ID: <505767.r4046517732@nixpkgs.nixlore.dev>
In-Reply-To: <505767@nixpkgs.nixlore.dev>
References: <505767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505767#pullrequestreview-4046517732
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~shellSession
$ nix-build -A ungoogled nixos/tests/chromium.nix
/nix/store/9wmlh1fksv1frzwx5aqwb2y9hsrkmajf-vm-test-run-chromium-ungoogled
~~~

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 505767`
Commit: `6b88b6047cd0459f422dc051467fd7fb9f88afa3`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ungoogled-chromium
- ungoogled-chromium.sandbox
- vscode-extensions.yzane.markdown-pdf

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
