From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-burn: better cudaCapability selection
Date: Tue, 19 May 2026 08:09:04 +0000
Message-ID: <516450.c4485703928@nixpkgs.nixlore.dev>
In-Reply-To: <516450@nixpkgs.nixlore.dev>
References: <516450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516450#issuecomment-4485703928
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the root of the problem just that GPU-burn doesn’t support building for multiple capabilities, so you’re forced to choose one? If so, I can take a look at patching it.

Yes, that's basically the issue.
