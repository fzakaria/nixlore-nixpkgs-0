From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Sat, 13 Dec 2025 12:39:08 +0000
Message-ID: <470163.c3649371161@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#issuecomment-3649371161
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated according to your suggestions, @imincik, but I get the following error and I have no idea how to resolve this:
```
gonsolo nixpkgs_shallow_filtered_blob:nix build .#python-ciel
error:
       … while calling the 'abort' builtin
         at /home/gonsolo/work/nixpkgs_shallow_filtered_blob/lib/customisation.nix:323:7:
          322|     else
          323|       abort "lib.customisation.callPackageWith: ${error}";
             |       ^
          324|

       error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "buildPythonApplication" at /nix/store/zfr95rghnr7948acvwsmyf1j5fvh3xjz-source/pkgs/by-name/py/python-ciel/package.nix:2'
```
