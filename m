From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken `staging-nixos` anchor link in `CONTRIBUTING.md`
Date: Sun, 02 Nov 2025 12:26:13 +0000
Message-ID: <457786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457786
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`CONTRIBUTING.md` says:](https://github.com/NixOS/nixpkgs/blob/54904ad70cd4abc2406aeedfa7d2b1fb659f309d/CONTRIBUTING.md#staging)

> Here's an overview of the different branches:
>
> | branch | `master` | `staging-next` | `staging` | [`staging-nixos`](https://github.com/NixOS/nixpkgs/blob/54904ad70cd4abc2406aeedfa7d2b1fb659f309d/CONTRIBUTING.md#test-driver-rebuild) |
> | --- | --- | --- | --- | --- |
> | Used for development | ✔️ | ❌ | ✔️ | ✔️ |
> | Built by Hydra | ✔️ | ✔️ | ❌ | ❌ |
> | [Mass rebuilds](https://github.com/NixOS/nixpkgs/blob/54904ad70cd4abc2406aeedfa7d2b1fb659f309d/CONTRIBUTING.md#changes-causing-mass-rebuilds) | ❌ | ⚠️  Only to fix Hydra builds | ✔️ | ❌[1] <https://github.com/NixOS/nixpkgs/blob/54904ad70cd4abc2406aeedfa7d2b1fb659f309d/CONTRIBUTING.md#user-content-fn-1-267112d51909808c55e2eaf86ee186f9>  |
> | Critical security fixes | ✔️ for non-mass-rebuilds | ✔️ for mass-rebuilds | ❌ | ✔️ |
> | Automatically merged into | `staging-next` & `staging-nixos` | `staging` | - | - |
> | Manually merged into | - | `master` | `staging-next` | `master` |

The `staging-nixos` anchor link does not work properly. It leads to `#test-driver-rebuild`, but there isn’t any elements with that `id` on that page.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457786
