From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: enable xwidgets support on Darwin
Date: Tue, 19 Aug 2025 15:32:56 +0000
Message-ID: <434941.c3201244073@nixpkgs.nixlore.dev>
In-Reply-To: <434941@nixpkgs.nixlore.dev>
References: <434941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434941#issuecomment-3201244073
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don’t have to specify `apple-sdk` as a build input. It’s included in `stdenv`. Just make the WebKitGTK input conditional on `!stdenv.hostPlatform.isDarwin`. (FWIW, `@NixOS/darwin-maintainers` is a good team to ping for general checks, as it has more members and bandwidth than the @NixOS/darwin-core platform maintainers.)
