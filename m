From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uclibc-ng: switch to GitHub
Date: Thu, 15 Oct 2026 10:21:45 +0000
Message-ID: <574175.c6189838941@nixpkgs.nixlore.dev>
In-Reply-To: <574175@nixpkgs.nixlore.dev>
References: <574175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574175#issuecomment-6189838941
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not both? `pkgs.fetchzip { urls = [ … ]; }` allows mirrors so you can fallback when [MS GitHub goes down](https://damrnelson.github.io/github-historical-uptime/)… `pkgs.fetchFromGitHub` just wraps `pkgs.fetchzip`. See [soupault](https://github.com/NixOS/nixpkgs/blob/c4327ff63b37feae9999e99fd305566a4b71ca83/pkgs/by-name/so/soupault/package.nix#L19-L25) in Nixpkgs.
