From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Wed, 10 Dec 2025 17:31:38 +0000
Message-ID: <441161.rc2607594276@nixpkgs.nixlore.dev>
In-Reply-To: <441161.rc2578209418@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.rc2578209418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2607594276
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/files/containers/etc/containers/registries.conf b/nixos/tests/gitlab/runner/podman-runner/files/containers/etc/containers/registries.conf

@SuperSandro2000 : These files come from:
https://github.com/containers/image_build/blob/main/buildah/Containerfile
And I extract them from `quay.io/buildah/stable:latest:/etc/containers` but not sure if I can extract them in Nix. Do you know a way?
