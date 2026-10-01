From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simplify and document team creation
Date: Thu, 01 Oct 2026 20:20:05 +0000
Message-ID: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting https://github.com/NixOS/nixpkgs/pull/565441#issuecomment-5939186408, we seem to have the following flow to create new nixpkgs teams:

> 1. Create the team (done).
> 1. Grant the team permissions on Nixpkgs (e.g. by becoming a child of `nixpkgs-maintainers`).
> 1. Run `sync.yml` workflow (manually or via schedule)
> 1. Merge the sync PR
> 1. Rebase this PR [read: addition to lib.teams] on the updated `master`

Most of this work can be done by any committer, but step 2 requires an org owner or a `nixpkgs-maintainers` maintainer to get involved, who typically run stretched thin. I think we should:

* Reduce or simplify this flow, if possible
* Document it _(along with optional matrix room creation)_

Documentation is easy to put in say `team-list.nix` (and i could take a swing a that), but do you have any ideas on how to first simplify?

CC @NixOS/nixpkgs-ci

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569160
