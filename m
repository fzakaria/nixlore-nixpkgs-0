From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: remote deployment with --profile-name: Permission denied
Date: Sat, 29 Aug 2026 14:06:25 +0000
Message-ID: <557687.c5462856764@nixpkgs.nixlore.dev>
In-Reply-To: <557687@nixpkgs.nixlore.dev>
References: <557687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557687#issuecomment-5462856764
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
debug: nixos_rebuild.process: calling run with args=['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '.#nixosConfigurations."vm-nixos-unstable".config.system.build.nixos-rebuild', '--keep-going', '--no-link'], kwargs={'stdout': -1}, env=None, append_local_env=None
debug: nixos_rebuild.process: captured output with stdout='/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11\n', stderr=None
debug: nixos_rebuild.services: detected newer version of script, re-exec'ing, current=/nix/store/bshjycw7z4nx57sqdy5hbqa765v365hv-nixos-rebuild-ng-26.05/bin/nixos-rebuild, new=/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11/bin/nixos-rebuild
nixos-rebuild: warning: --ask-elevate-password without --elevate, falling back to --elevate=sudo
Traceback (most recent call last):
  File "/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11/bin/.nixos-rebuild-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 443, in main
    execute(sys.argv)
    ~~~~~~~^^^^^^^^^^
  File "/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/__init__.py", line 378, in execute
    profile = Profile.from_arg(args.profile_name)
  File "/nix/store/0z85f9i9pd14zg4s5ckw20c9yff4mkk0-nixos-rebuild-ng-26.11/lib/python3.14/site-packages/nixos_rebuild/models.py", line 215, in from_arg
    path.parent.mkdir(mode=0o755, parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/nix/var/nix/profiles/system-profiles'
```
