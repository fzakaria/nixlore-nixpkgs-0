From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: mark package as insecure
Date: Thu, 19 Feb 2026 07:43:50 +0000
Message-ID: <491337.r3823978898@nixpkgs.nixlore.dev>
In-Reply-To: <491337@nixpkgs.nixlore.dev>
References: <491337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491337#pullrequestreview-3823978898
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
$ nix-build -A minio
[...]
       error: Package ‘minio-2025-10-15T17-29-55Z’ in /home/tom/git/NixOS/nixpkgs/pkgs/by-name/mi/minio/package.nix:69 is marked as insecure, refusing to evaluate.


       Known issues:
        - minio has been abandoned by upstream and will be removed for 26.05. Users should migrate to alternatives such as Garage, SeaweedFS, or Ceph. S3-compatible clients such as rclone can be used to move data.

       You can install it anyway by allowing this package, using the
       following methods:
[...]
```

Reviewed-by: herbetom <herbetom@users.noreply.github.com>
