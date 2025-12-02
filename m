From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] docs: gitlab-runner with example & VM test (shell-runner & podman-runner)
Date: Tue, 02 Dec 2025 04:22:53 +0000
Message-ID: <441161.rc2579530547@nixpkgs.nixlore.dev>
In-Reply-To: <441161.rc2578209418@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev> <441161.rc2578209418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161#discussion_r2579530547
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab/runner/podman-runner/files/containers/etc/containers/registries.conf b/nixos/tests/gitlab/runner/podman-runner/files/containers/etc/containers/registries.conf

Jeah these files come from the official podman container, I will probably get them from a derivation. I will leave them as they are: to make podman in the job container work as expected.
