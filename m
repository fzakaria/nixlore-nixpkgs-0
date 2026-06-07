From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: enable __structuredAttrs
Date: Sun, 07 Jun 2026 20:34:52 +0000
Message-ID: <528753.c4644023627@nixpkgs.nixlore.dev>
In-Reply-To: <528753@nixpkgs.nixlore.dev>
References: <528753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528753#issuecomment-4644023627
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on 2 more pressing PRs (#528764 and fixing Emacs 30 build failires on darwin).  I can have another look at this after that.

@panchoh Could you run Emacs [tests](https://github.com/NixOS/nixpkgs/blob/8d71f6e12d56c43a8da19b0656cd27b66e8d8831/pkgs/applications/editors/emacs/make-emacs.nix#L483-L487), especially the `withPackages` test?
