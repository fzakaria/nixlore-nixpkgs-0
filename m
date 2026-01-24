From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exactaudiocopy: set pname and version instead of name
Date: Sat, 24 Jan 2026 00:03:41 +0000
Message-ID: <483007.c3793071049@nixpkgs.nixlore.dev>
In-Reply-To: <483007@nixpkgs.nixlore.dev>
References: <483007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483007#issuecomment-3793071049
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a 404 on cygwin right now:
```
 export NIXPKGS_ALLOW_UNFREE=1;nix build .#exactaudiocopy --impure
error: Cannot build '/nix/store/rb9z0zis0gxlsdv6a9yjj9c2qkjy7fd2-cygwin-3.6.1-1-x86_64.tar.xz.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/v2kbp9xz2mdfvlm108qr3n1xp88m5my9-cygwin-3.6.1-1-x86_64.tar.xz
       Last 18 log lines:
       > structuredAttrs is enabled
       >
       > trying https://mirrors.kernel.org/sourceware/cygwin/x86_64/release/cygwin/cygwin-3.6.1-1-x86_64.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) SSL certificate OpenSSL verify result: unable to get local issuer certificate (20)
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download cygwin-3.6.1-1-x86_64.tar.xz from any mirror
       For full logs, run:
         nix log /nix/store/rb9z0zis0gxlsdv6a9yjj9c2qkjy7fd2-cygwin-3.6.1-1-x86_64.tar.xz.drv
error: Cannot build '/nix/store/b9m0k3shyrkcrxdpc7z71by0r4y96985-patched_eac-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/h8qdqzm6xiac3pz45j2k5i6cccrgzmpc-patched_eac-1.8.0
error: Cannot build '/nix/store/xa7zgsraikqw2lk6231jm406fdmc0x8q-exact-audio-copy.desktop.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qjbfqfyq3nkkx4fhw5g75sgzf0byv0wa-exact-audio-copy.desktop
error: Cannot build '/nix/store/dmhnpk90xdqji3a4pbf0gqvk2b4p40nj-exact-audio-copy-1.8.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xgvb4ircvrxm7pf4vkk2m3rwij6k0ikn-exact-audio-copy-1.8.0
```
https://github.com/user-attachments/assets/487f1407-29b0-4e07-a755-d67c22c37aea
