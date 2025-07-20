From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-ls: 1.1.1 -> 1.1.2
Date: Sun, 20 Jul 2025 15:56:31 +0000
Message-ID: <425907.c3094617381@nixpkgs.nixlore.dev>
In-Reply-To: <425907@nixpkgs.nixlore.dev>
References: <425907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425907#issuecomment-3094617381
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nickCao any chance you have the source store-path locally?

Because I now get a hash mismatch and I'd like to see if it's just a case of "another person thinks force-pushing tags is a good idea" or something else

```
trying https://github.com/alesbrelih/gitlab-ci-ls/archive/1.1.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  516k  100  516k    0     0   703k      0 --:--:-- --:--:-- --:--:--  703k
unpacking source archive /build/download.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/cls4wa6hfh1i10qf75dpyim2cbarhz54-source.drv':
           likely URL: https://github.com/alesbrelih/gitlab-ci-ls/archive/1.1.2.tar.gz
            specified: sha256-yJA6xdeLJVPbHI2VdRAmsYvuULCJk40ntIJ0JIWsZds=
                  got: sha256-0AVi/DyaWh+dCXm/jUf3M63KjobJWCCKHDvm1xGUzCw=
error: 1 dependencies of derivation '/nix/store/3yhd6zcvp2m4g2dixdrl64qqcwna4sxw-gitlab-ci-ls-1.1.2-vendor-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1r746f1k57nyvlfxm9asnc2k1swfsfxz-gitlab-ci-ls-1.1.2.drv' failed to build

```
