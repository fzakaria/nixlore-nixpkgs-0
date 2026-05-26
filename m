From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbdoom-3-bfg: Fix on Apple platforms
Date: Tue, 26 May 2026 22:43:10 +0000
Message-ID: <465115.c4549641453@nixpkgs.nixlore.dev>
In-Reply-To: <465115@nixpkgs.nixlore.dev>
References: <465115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465115#issuecomment-4549641453
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @Zaechus. directx-shader-compiler is broken on master on Darwin which blocks building of this package. However, that should be fixed with #524614. If that is merged, than this PR would work to fix building of this package on Darwin.
