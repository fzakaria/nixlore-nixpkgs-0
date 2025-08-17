From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sun, 17 Aug 2025 16:45:35 +0000
Message-ID: <434002.r3126402689@nixpkgs.nixlore.dev>
In-Reply-To: <434002@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#pullrequestreview-3126402689
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry, I should have been more clear.  I mean the second commit message can be just **one line** `emacsPackages.eglot-booster: init at 0-unstable-2025-07-16`.  This is the convention of adding new packages in Nixpkgs.

If you really want to have these in the commit message, I think it is also fine.

```
emacsPackages.eglot-booster: fix version for updateScript

emacsPackages.eglot-booster: removed unnecessary packages

emacsPackages.eglot-booster: patch to help finding emacs-lsp-booster executable

emacsPackages.eglot-booster: fix version, rev, and hash

emacsPackages.eglot-booster: postPatch removed for future PR
```

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
