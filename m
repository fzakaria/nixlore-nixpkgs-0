From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netavark: 1.17.2 -> 2.0.0
Date: Tue, 30 Jun 2026 10:59:17 +0000
Message-ID: <530501.c4842654074@nixpkgs.nixlore.dev>
In-Reply-To: <530501@nixpkgs.nixlore.dev>
References: <530501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530501#issuecomment-4842654074
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vdemeester , I think this PR should be reverted due to missing podman upgrade.

From linked release notes (first line !)

> This is major release with breaking changes. It is required for podman 6.0 and buildah 1.44 and only supported to be used with them together. Packagers need to ensure they update the versions in sync.
