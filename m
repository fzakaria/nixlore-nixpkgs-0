From: "kpcyrd" <kpcyrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] repro-env: adopt package, fix podman path
Date: Tue, 28 Apr 2026 00:07:14 +0000
Message-ID: <514247.c4331370428@nixpkgs.nixlore.dev>
In-Reply-To: <514247@nixpkgs.nixlore.dev>
References: <514247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514247#issuecomment-4331370428
X-GitHub-Login: kpcyrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed there may be a problem in the podman nix package, using `podman run --init` expects `/usr/bin/catatonit` to exist, this should probably also be a /nix/... path.
