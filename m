From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundthread: init at 0.4.0-beta
Date: Fri, 20 Nov 2026 21:51:03 +0000
Message-ID: <479100.c7051473166@nixpkgs.nixlore.dev>
In-Reply-To: <479100@nixpkgs.nixlore.dev>
References: <479100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479100#issuecomment-7051473166
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux fails:
> ...
> Not sure if we need to set something or that is just not supported.

According to the releases pages, it should be supported, as it provides linux arm64 assets: https://github.com/j-p-higgins/SoundThread/releases/tag/v0.4.0-beta

But I'm not sure why this fails and I don't have a aarch64 machine to investigate. For now, I can restrict platforms to linux x86_64, and the wider availability can be investigated later.
