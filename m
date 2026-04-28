From: "PartlyAwesome" <PartlyAwesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-desktop: 1.12.1 -> 1.13.0
Date: Tue, 28 Apr 2026 12:38:53 +0000
Message-ID: <511258.c4335290511@nixpkgs.nixlore.dev>
In-Reply-To: <511258@nixpkgs.nixlore.dev>
References: <511258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511258#issuecomment-4335290511
X-GitHub-Login: PartlyAwesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is functional and works as intended. Any chance of getting this merged?

@matteo-pacini @rsniezek @SebTM

Terminal output of testing commands
```
hayley@main /e/nixos (master) [1]> nix build github:r-ryantm/nixpkgs/bf416ab8945d3cfa7bf36d457741e5e4458dcfaa#protonmail-desktop
ProtonMail-desktop-beta.deb> structuredAttrs is enabled
ProtonMail-desktop-beta.deb> trying https://proton.me/download/mail/linux/1.13.0/ProtonMail-desktop-beta.deb
ProtonMail-desktop-beta.deb>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
ProtonMail-desktop-beta.deb>                                  Dload  Upload  Total   Spent   Left   Speed
ProtonMail-desktop-beta.deb> 100 79.30M 100 79.30M   0      0 78.44M      0   00:01   00:01         78.02M
protonmail-desktop> Running phase: unpackPhase
protonmail-desktop> unpacking source archive /nix/store/5bxgcjakfrrdr1zyvwcrw06zvy16n5xj-ProtonMail-desktop-beta.deb
protonmail-desktop> source root is root
protonmail-desktop> setting SOURCE_DATE_EPOCH to timestamp 1775570755 of file "root/usr/share/pixmaps/proton-mail.png"
protonmail-desktop> Running phase: patchPhase
protonmail-desktop> Running phase: updateAutotoolsGnuConfigScriptsPhase
protonmail-desktop> Running phase: installPhase
protonmail-desktop> Running phase: fixupPhase
protonmail-desktop> shrinking RPATHs of ELF executables and libraries in /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0
protonmail-desktop> checking for references to /build/ in /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0...
protonmail-desktop> patching script interpreter paths in /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0
protonmail-desktop> stripping (with command strip and flags -S -p) in  /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0/bin
hayley@main /e/nixos (master)> ls -la /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0
                               ls -la /nix/store/lmsjrz517h737z05437zn5jrqmv5c23p-protonmail-desktop-1.13.0/bin
total 0
dr-xr-xr-x 1 root root        16 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 5793896 Apr 28 13:32 ..
dr-xr-xr-x 1 root root        22 Jan  1  1970 bin
dr-xr-xr-x 1 root root        80 Jan  1  1970 share
total 4
dr-xr-xr-x 1 root root  22 Jan  1  1970 .
dr-xr-xr-x 1 root root  16 Jan  1  1970 ..
-r-xr-xr-x 2 root root 511 Jan  1  1970 proton-mail
```
Screenshot of working application
https://github.com/user-attachments/assets/4f0bde2b-67b3-4806-9d5a-d0139c2afd80
