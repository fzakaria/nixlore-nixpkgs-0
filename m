From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] t3code: split into standalone wrapper
Date: Fri, 03 Jul 2026 23:15:02 +0000
Message-ID: <535810.c4879798624@nixpkgs.nixlore.dev>
In-Reply-To: <535810@nixpkgs.nixlore.dev>
References: <535810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535810#issuecomment-4879798624
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the PR and I also added another commit so it's easier to understand the changes made by this PR.

First commit: move from package.nix to unwrapped.nix. To ensure the commit still builds, I added an `import ./unwrapped.nix` to `package.nix`.

Second commit: the actual wrapper changes.
