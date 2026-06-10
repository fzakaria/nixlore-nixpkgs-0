From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rclone: 1.74.2 -> 1.74.3
Date: Wed, 10 Jun 2026 14:58:31 +0000
Message-ID: <530177.c4671585558@nixpkgs.nixlore.dev>
In-Reply-To: <530177@nixpkgs.nixlore.dev>
References: <530177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530177#issuecomment-4671585558
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

celeste and resticprofile are already broken.

python313Packages.rclone-python seems to have been a flaky test run:

```
[nix-shell:~/.cache/nixpkgs-review/pr-530177/nixpkgs]$ nix build -f . python313Packages.rclone-python --argstr system aarch64-linux --print-out-paths
/nix/store/kisx2fy9jm7w0qwlbh3kxkligm4shwab-python3.13-rclone-python-0.1.23
```
