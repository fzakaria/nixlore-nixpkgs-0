From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sat, 28 Nov 2026 20:45:13 +0000
Message-ID: <539500.c7245514463@nixpkgs.nixlore.dev>
In-Reply-To: <539500@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-7245514463
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neither, `XYZ.app` is a directory containing the binary and resources needed to run the app and some metadata. See https://en.wikipedia.org/wiki/Bundle_(macOS)#Application_bundles

However you can run the app via `open $out/Applications/XYZ.app` (given `$out`)
