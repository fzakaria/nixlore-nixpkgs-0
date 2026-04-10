From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undock: 0.11.0 -> 0.12.0
Date: Fri, 10 Apr 2026 10:32:52 +0000
Message-ID: <508562.r4089006218@nixpkgs.nixlore.dev>
In-Reply-To: <508562@nixpkgs.nixlore.dev>
References: <508562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508562#pullrequestreview-4089006218
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
[nix-shell:~/.cache/nixpkgs-review/pr-508562]$ undock registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3 /tmp/und
Fri, 10 Apr 2026 12:31:13 CEST INF Extracting source src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:15 CEST INF Computed cache digest docker-2ad1060c55491936ce5398d373974004ffdb4964238648f3aff521dc94cd29a5 src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:16 CEST INF Getting image source signatures src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:16 CEST INF Copying blob sha256:6feb58580634e40db0bd6579e6eb34d1f9869493e533b7661c2202f496877143 src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:18 CEST INF Copying config sha256:10f849c0ddd9e4751a6c917e54231161bec7709c9b862d7b415d22a0ef1cc114 src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:18 CEST INF Writing manifest to image destination src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3
Fri, 10 Apr 2026 12:31:18 CEST INF Extracting blob blob=sha256:6feb58580634e40db0bd6579e6eb34d1f9869493e533b7661c2202f496877143 media-type=application/vnd.oci.image.layer.v1.tar+gzip platform=darwin/arm64/v8 src=registry.gitlab.com/gitlab-org/software-delivery/release-platform-canary:v1.3

[nix-shell:~/.cache/nixpkgs-review/pr-508562]$ ls /tmp/und/
release-platform-canary

[nix-shell:~/.cache/nixpkgs-review/pr-508562]$ file /tmp/und/release-platform-canary
/tmp/und/release-platform-canary: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, Go BuildID=7v6LfYX-559_0KZgeKIf/_qkDQlPOGmCbUrChA-rv/2Mi_jp8XKggafBNnPvTO/E7euLLHQSorsSD1n1Wur, BuildID[sha1]=79a2ce1437592c1127f28bde5abc9380d506bf9b, stripped
```

Reviewed-by: nolith <nolith@users.noreply.github.com>
