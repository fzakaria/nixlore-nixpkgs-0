From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_beets_2.5.1_=E2=86=92_2.6.1?=
Date: Fri, 15 May 2026 18:54:33 +0000
Message-ID: <490060.c4462478606@nixpkgs.nixlore.dev>
In-Reply-To: <490060@nixpkgs.nixlore.dev>
References: <490060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490060#issuecomment-4462478606
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AskoldMakaruk @doronbehar Could this be backported? When I try to update my pkgs on 25.11 now I get:

```
       Known issues:
        - CVE-2026-42052: Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting')

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘python3.13-beets-2.5.1’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "python3.13-beets-2.5.1"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘python3.13-beets-2.5.1’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "python3.13-beets-2.5.1"
              ];
            }
```
