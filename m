From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] emacs: bump elisp packages
Date: Sun, 30 Nov 2025 07:08:53 +0000
Message-ID: <466392.c3592296805@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392#issuecomment-3592296805
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.  I planned to do the bump immediately after [25.11 branch-off][0], but I do not have enough free time recently.

I have verified that this diff is the same as my local run of `update-from-overlay` against `emacs-overlay` `6726be2908c4c3461d08f7aadcacc17967198d28`.

As [usual], we should identify new failed builds after this bump and either fix them locally or report them to upstream.  I am building all elisp packages now to find new failed builds.

---

This PR probably contains breaking changes, so it is not allowed to be backported to stable release 25.05 to fix #466358 and #465282.  A PR bumping only `org` (and maybe also other packages needed by the bump of `org`) is suitable for #466358 and #465282.  (EDIT: I created https://github.com/NixOS/nixpkgs/pull/466653 and #466953 to fix these two issues.)

[usual]: https://github.com/NixOS/nixpkgs/pull/450556
[0]: https://www.github.com/NixOS/nixpkgs/issues/443568
