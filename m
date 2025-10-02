From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aseprite: 1.3.13 -> 1.3.15.3
Date: Thu, 02 Oct 2025 19:25:19 +0000
Message-ID: <445859.c3362638461@nixpkgs.nixlore.dev>
In-Reply-To: <445859@nixpkgs.nixlore.dev>
References: <445859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445859#issuecomment-3362638461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, here are the logs:
```
aseprite-strings> building '/nix/store/w78md9q93b2i3g6fnbpvbmriynbvv3qk-aseprite-strings.drv'
aseprite-strings>
aseprite-strings> trying https://github.com/aseprite/strings/archive/a8d05093dfa21398210168f4f08fc9449350c01c.tar.gz
aseprite-strings>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
aseprite-strings>                                  Dload  Upload   Total   Spent    Left  Speed
aseprite-strings>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
aseprite-strings> 100  674k    0  674k    0     0   708k      0 --:--:-- --:--:-- --:--:-- 1725k
aseprite-strings> unpacking source archive /tmp/nix-build-aseprite-strings.drv-0/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/w78md9q93b2i3g6fnbpvbmriynbvv3qk-aseprite-strings.drv':
         specified: sha256-8OwwHCFP55pwLjk5O+a36hDZf9uX3P7cNliJM5SZdAg=
            got:    sha256-Ge6gRwVCaWwmVegiJmINEHirvgTJIG3DW7T8WEQLBao=
error: 1 dependencies of derivation '/nix/store/qznji4d67jbbnhvk1z21j0acfp3zbvf6-aseprite-1.3.15.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hbl42ipbd0sxx5kzq6g8vq6ivjrnmqma-review-shell.drv' failed to build
```
