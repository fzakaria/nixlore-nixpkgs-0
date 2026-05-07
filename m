From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.6.3 -> 2.6.4
Date: Thu, 07 May 2026 00:32:54 +0000
Message-ID: <517483.c4393195087@nixpkgs.nixlore.dev>
In-Reply-To: <517483@nixpkgs.nixlore.dev>
References: <517483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517483#issuecomment-4393195087
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to add iolib to passthru.tests but because of the lispWrapping that happens in all-packages.nix a lisp compiler derivation doesn't have access to its own pkgs. We could add the latest sbclPackages.iolib and stumpwm to every sbcl's passthru, regardless of version, but I guess at that point I'd rather just do it explicitly in a comment on the PR...
