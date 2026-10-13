From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.updater: refactor `Ide` & `VersionInfo` methods
Date: Tue, 13 Oct 2026 10:57:36 +0000
Message-ID: <573006.c6144022432@nixpkgs.nixlore.dev>
In-Reply-To: <573006@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006#issuecomment-6144022432
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `HashedUrl` commit was glossing over handling of None-values in the `urls` dict, so I added an [earlier commit](https://github.com/NixOS/nixpkgs/pull/573006/changes/40afcb2c4df8951e4387d610a4ed778dc216ee9a) to refactor that explicitly. Other than a [tweak](https://github.com/NixOS/nixpkgs/pull/573006/changes/40afcb2c4df8951e4387d610a4ed778dc216ee9a#diff-2a4af2e6c083d55e36aa35d65544de545e7a681340416de885811ed477f80476R84-R86) to `latest_version_info`, this doesn't affect the final diff.
