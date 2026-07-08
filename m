From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.192.0 -> 3.228.0
Date: Wed, 08 Jul 2026 20:11:02 +0000
Message-ID: <507765.r4657583976@nixpkgs.nixlore.dev>
In-Reply-To: <507765@nixpkgs.nixlore.dev>
References: <507765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507765#pullrequestreview-4657583976
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the Nixpkgs `pulumi` package set to Pulumi **3.228.0**, refreshing the upstream source hash and Go vendoring hashes to match the new release. The plugin language hosts (`pulumi-go`, `pulumi-nodejs`, `pulumi-python`) continue to inherit `version`/`src` from the main `pulumi` derivation, with only their `vendorHash` values updated accordingly.

**Changes:**
- Bump `pulumi` from **3.192.0 → 3.228.0** and update the `fetchFromGitHub` source hash.
- Update `vendorHash` for the main `pulumi` build.
- Update `vendorHash` for `pulumi-go`, `pulumi-nodejs`, and `pulumi-python` language host derivations.

### Reviewed changes

Copilot reviewed 4 out of 4 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/pu/pulumi/package.nix | Version bump to 3.228.0 and updated source/vendor hashes for the main Pulumi CLI build. |
| pkgs/by-name/pu/pulumi/plugins/pulumi-go/package.nix | Updated Go module `vendorHash` for the Go language host to match new Pulumi source. |
| pkgs/by-name/pu/pulumi/plugins/pulumi-nodejs/package.nix | Updated Go module `vendorHash` for the Node.js language host to match new Pulumi source. |
| pkgs/by-name/pu/pulumi/plugins/pulumi-python/package.nix | Updated Go module `vendorHash` for the Python language host to match new Pulumi source. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
