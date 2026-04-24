From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: update patches for tree-sitter 0.26 compatibility
Date: Fri, 24 Apr 2026 21:12:00 +0000
Message-ID: <513084.c4316437618@nixpkgs.nixlore.dev>
In-Reply-To: <513084@nixpkgs.nixlore.dev>
References: <513084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513084#issuecomment-4316437618
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @kfiz , maybe `emacs-macport` also needs these patches?
> 
this is a known issue that `emacs-mac` is not going to fix for v30 following upstream's position on this, see https://github.com/jdtsmith/emacs-mac/issues/121.

I don't see any harm in applying this here at nixpkgs, though. Seems that there is a fix in upstream master for this  that might land in v31.1.
