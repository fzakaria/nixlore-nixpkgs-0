From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.sdk_10_0: Hydra build fails on aarch64-darwin (disk space exhaustion)
Date: Mon, 16 Mar 2026 16:56:05 +0000
Message-ID: <500454.c4069159472@nixpkgs.nixlore.dev>
In-Reply-To: <500454@nixpkgs.nixlore.dev>
References: <500454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500454#issuecomment-4069159472
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened a month or two ago as well, and I think it was considered transient.  I asked the infra team to restart some builds, and they did, but it was a pain in the ass.

If we get #499865 in soon and backported, it'll "fix" this.
