From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-git-sh: add unwrapped variant
Date: Tue, 06 Oct 2026 12:07:58 +0000
Message-ID: <556180.c6015894819@nixpkgs.nixlore.dev>
In-Reply-To: <556180@nixpkgs.nixlore.dev>
References: <556180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556180#issuecomment-6015894819
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there are a few issues here, but the biggest one is that none of it's needed: you can just do `source ${pkgs.fzf-git-sh.src}/fzf-git.sh"` in your shell config (`programs.bash.initExtra`, `programs.zsh.initContent`, etc), to use the unmodified version.
