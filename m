From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipatool: fix build with proxyVendor
Date: Mon, 13 Jul 2026 11:55:46 +0000
Message-ID: <541418.r4684451182@nixpkgs.nixlore.dev>
In-Reply-To: <541418@nixpkgs.nixlore.dev>
References: <541418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541418#pullrequestreview-4684451182
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes the `ipatool` Nix package build by switching `buildGoModule` to use `proxyVendor`, avoiding failures related to `-mod=vendor` resolution.

**Changes:**
- Updated `vendorHash` for `ipatool` 2.3.1.
- Enabled `proxyVendor = true` to fetch dependencies via the Go module proxy rather than vendoring.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
