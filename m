From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mitmproxy-macos: fix download hash
Date: Mon, 08 Dec 2025 17:31:47 +0000
Message-ID: <468492.c3628188401@nixpkgs.nixlore.dev>
In-Reply-To: <468492@nixpkgs.nixlore.dev>
References: <468492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468492#issuecomment-3628188401
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are built from the same tags https://github.com/mitmproxy/mitmproxy_rs/tags
> 
> Someone just needs to convert it to a source build...

The download from PyPi includes a prebuilt binary for MacOS. If we convert that to a source build, we need to sign and notarize the resulting app. Will our build system do that?
