From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] CONTRIBUTING: sync the PR template and allow adapting the checkboxes
Date: Mon, 09 Nov 2026 16:27:43 +0000
Message-ID: <585559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585559
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The template asks contributors to "check what applies" and says the
entries are not hard requirements, but it never says what to do with
entries that cannot apply at all, such as the NixOS test entries on a
change that does not touch NixOS.

Both readings seemed to have exist until then.

- Some contributors leave every entry in place and tick nothing.
- Others prune what cannot apply so that the summary stays readable.

Nothing in our guide forbids either, yet someone has raised this
needs to be codified because the idea of removing things is awful.

Volunteering my precious free time for what looks like to me a fruitless
endeavor, here we are.

We state that both are fine and that neither is a merge requirement, and
tell reviewers not to spend review time on it.

Additionally, sync the PR template with the CONTRIBUTING guide as it seems the codification process has rotted.

(Note, this PR follows one of the reading here.)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585559
base-commit: 6649f68feab47c493489447c15c8f4c4e148a585
