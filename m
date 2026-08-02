From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: remove unneeded buildWithGit override for elisp packages
Date: Sun, 02 Aug 2026 06:07:50 +0000
Message-ID: <548095.c5155835278@nixpkgs.nixlore.dev>
In-Reply-To: <548095@nixpkgs.nixlore.dev>
References: <548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548095#issuecomment-5155835278
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering maintenance burden, I think it is a good idea to clean up old overrides that are not needed by the current elisp packages in Nixpkgs.  In addition, I do not think we should, and it is impractical to, support older snapshots of elisp packages (a new Nixpkgs with an old emacs-overlay). 

However, IIRC, @adisbladis once said not to delete old overrides.  Maybe adisbladis has something to share.
