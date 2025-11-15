From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: replace `git` with `gitMinimal`
Date: Sat, 15 Nov 2025 20:46:38 +0000
Message-ID: <461965.c3536873983@nixpkgs.nixlore.dev>
In-Reply-To: <461965@nixpkgs.nixlore.dev>
References: <461965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461965#issuecomment-3536873983
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Let's address the issue to keep git or not in a new PR, WDYT ?

Also, this is reproducible since the `.git` directory is removed, no worry about that.

Probably that `git` is required to get the commit, but it is not done like that in Nix, it is using a `COMMIT` file containing the short commit ID.

Anyway, don't worry too much, `git` is only using in `nativeBuildInputs`, so only during the builds.
