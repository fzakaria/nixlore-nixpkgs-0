From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Tue, 28 Apr 2026 14:58:57 +0000
Message-ID: <513848.c4336467452@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4336467452
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I should just use their OCI images, but it's very tedious to get a sha256sum of some file in a container image (probably skill issue). If there's a easier way to do it, I'm all for not packaging plugins & patching this.

In your example from #513847, you used `secrets-aws` from https://github.com/openbao/openbao-plugins.
https://github.com/openbao/openbao-plugins publishes the same binaries via GitHub release assets and OCI images.

Meaning the checksum for https://github.com/openbao/openbao-plugins/pkgs/container/openbao-plugin-secrets-aws/544394368?tag=v0.2.0 is also in `checksums-secrets-aws.txt` from https://github.com/openbao/openbao-plugins/releases/tag/secrets-aws-v0.2.0.

Does that make using OCI images for plugins easier for you?
