From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: update-sources.py: use Sequoia instead of GnuPG
Date: Sun, 19 Oct 2025 22:53:05 +0000
Message-ID: <453639.c3420026620@nixpkgs.nixlore.dev>
In-Reply-To: <453639@nixpkgs.nixlore.dev>
References: <453639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453639#issuecomment-3420026620
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing:
```
      % for pkg in _1password-gui{,-beta}; do
       nix-shell ~nixpkgs/maintainers/scripts/update.nix --argstr commit true --argstr skip-prompt true --argstr commit true --argstr package ${pkg}
      done

      Going to be running update for following packages:
       - 1password-8.11.11

      Running update for:
      Preparing worktree (new branch 'update-tmp_manrfba')
      Updating files: 100% (49124/49124), done.
      HEAD is now at 1c8e629a6193 _1password-gui: update-sources.py use Sequoia
      Enqueuing group of 1 packages
       - 1password-8.11.11: UPDATING ...
      [master 6228d7811fce] _1password-gui: 8.11.11 -> 8.11.14
       Date: Sun Oct 19 22:42:25 2025 +0000
       1 file changed, 10 insertions(+), 10 deletions(-)
      Deleted branch update-tmp_manrfba (was 6228d7811fce).

      Packages updated!

      Going to be running update for following packages:
       - 1password-8.11.14-19.BETA

      Running update for:
      Preparing worktree (new branch 'update-tmpezi_89b8')
      Updating files: 100% (49124/49124), done.
      HEAD is now at 6228d7811fce _1password-gui: 8.11.11 -> 8.11.14
      Enqueuing group of 1 packages
       - 1password-8.11.14-19.BETA: UPDATING ...
      [master cd5f65a2f240] _1password-gui-beta: 8.11.14-19.BETA -> 8.11.16-30.BETA
       Date: Sun Oct 19 22:43:03 2025 +0000
       1 file changed, 10 insertions(+), 10 deletions(-)
      Deleted branch update-tmpezi_89b8 (was cd5f65a2f240).

      Packages updated!
```
