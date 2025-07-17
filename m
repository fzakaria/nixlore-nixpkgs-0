From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Option Feature Request: github-runners.urlFile
Date: Thu, 17 Jul 2025 02:02:33 +0000
Message-ID: <425974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425974
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `services.github-runners.<name>.url` option requires the GitHub repository or organization URL to be stored directly in the NixOS configuration. This is not ideal for URLs that are considered secret or are managed dynamically.

**Proposal**
Add a new option, `urlFile`, as an alternative to `url`.
-   `urlFile` would accept a path to a file containing the runner URL.

This behavior would mirror the existing `tokenFile` option, allowing all runner secrets to be managed externally from the Nix store.

**Notify maintainers**
@veehaitch

**Is this issue important to you?**

Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [issues you find important](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425974
