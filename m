From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magika-cli: 1.0.2 -> 1.1.0
Date: Sun, 03 May 2026 02:56:02 +0000
Message-ID: <515924.r4215798148@nixpkgs.nixlore.dev>
In-Reply-To: <515924@nixpkgs.nixlore.dev>
References: <515924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515924#pullrequestreview-4215798148
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515924`
Commit: `45ba4d86d32c534a8dae848762d960c4f74392d9`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- magika-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- magika-cli
```console
> nix-build --attr 'pkgs.pkgs.magika-cli.passthru.tests'

# x86_64-linux
Checking:
magika detects the correct language from content even when the file extension is wrong
expected /nix/store/2x9d3gr61cq3yd8zh5n7drdp2dpkmdqd-expected and actual /nix/store/czh9qrf6vll9wdl7y5cff7m3l0kzsh8r-actual match.
OK
/nix/store/y56q9k589gmnfhc10zvxbsahy63rgpkc-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong

# aarch64-linux
Checking:
magika detects the correct language from content even when the file extension is wrong
expected /nix/store/qcz0bahh282k1hb9h8zq6ddrdfk9baq0-expected and actual /nix/store/qq1vj4cm246cxr2a81fidqfkghwr4015-actual match.
OK
/nix/store/r87a1i1fnnd5nzv9kdsjanxgay864zlc-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
