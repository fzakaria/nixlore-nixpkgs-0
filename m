From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-generate-config: reorder LUKS and LVM
Date: Tue, 13 Oct 2026 13:53:55 +0000
Message-ID: <501317.r5504619575@nixpkgs.nixlore.dev>
In-Reply-To: <501317@nixpkgs.nixlore.dev>
References: <501317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501317#pullrequestreview-5504619575
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Picked a random open PR to review: I try to review at least one PR for every one I open.)

## Commentary

There's a typo in the commit message: I think "reoder" should be "reorder".

This change sounds sensible, but I'm a bit wary of merging it without being able to validate the problem exists and this change fixes it. Another committer more familiar with this code might be willing to merge this as-is, but ideally I'd want to see a regression test covering this scenario, or at least a set of manual steps to reproduce the problem and validate the fix.

## Checklists

Updated module checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#reviewing-contributions

- [x] Module maintainers notified
    - *Somewhat to my surprise, there don't seem to be any*
- [ ] Module tests succeeding
    - *See commentary*
- [x] Introduced options correct
    - [x] Types correct, and no deprecated types used
    - [x] Description, default and example provided
- [x] Option changes are back-compatible (use `mkRenamedOptionModuleWith` or `lib.versionAtLeast config.system.stateVersion` if required)
- [x] Removed options declared with `mkRemovedOptionModule`
- [x] Non-back-compatible changes are mentioned in release notes
- [x] Documentation updated

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>
