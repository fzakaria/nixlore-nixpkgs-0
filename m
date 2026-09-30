From: "robin-nitrokey" <robin-nitrokey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey-app2: 2.5.2 -> 2.7.1
Date: Wed, 30 Sep 2026 19:46:05 +0000
Message-ID: <539029.c5918451143@nixpkgs.nixlore.dev>
In-Reply-To: <539029@nixpkgs.nixlore.dev>
References: <539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539029#issuecomment-5918451143
X-GitHub-Login: robin-nitrokey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitrokey-app2 v2.7.1 used nitrokey v0.5.0-rc.1. v0.5.0 includes breaking changes that have not been present in v0.5.0-rc.1, see mainly https://github.com/Nitrokey/nitrokey-app2/pull/468. So packaging nitrokey-app2 v2.7.1 with nitrokey v0.5.0 would require some patching.

We are currently preparing a new release v2.8.0 for nitrokey-app2 that uses the proper nitrokey v0.5.0 release. I would recommend to wait for this release instead of trying to make v2.7.1 work. This release will be much faster!
