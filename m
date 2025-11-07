From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich: Problems with machine-learning
Date: Fri, 07 Nov 2025 21:42:33 +0000
Message-ID: <459159.c3505097540@nixpkgs.nixlore.dev>
In-Reply-To: <459159@nixpkgs.nixlore.dev>
References: <459159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459159#issuecomment-3505097540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it looks like this:
```
$ ls -al /var/cache/immich/*
/var/cache/immich/clip:
total 26
drwxr-xr-x 3 immich immich 3 Oct  2  2024 .
drwxr-xr-x 5 immich immich 5 Nov  3 19:54 ..
drwxr-xr-x 6 immich immich 9 Oct  2  2024 ViT-B-32__openai

/var/cache/immich/facial-recognition:
total 26
drwxr-xr-x 3 immich immich 3 Oct  2  2024 .
drwxr-xr-x 5 immich immich 5 Nov  3 19:54 ..
drwxr-xr-x 6 immich immich 8 Oct  2  2024 buffalo_l

/var/cache/immich/ocr:
total 26
drwx------ 3 immich immich 3 Nov  3 19:54 .
drwxr-xr-x 5 immich immich 5 Nov  3 19:54 ..
drwx------ 4 immich immich 4 Nov  3 19:56 PP-OCRv5_mobile
```
