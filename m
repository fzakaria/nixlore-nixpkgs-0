From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: wrap app binary into bin on darwin
Date: Wed, 11 Feb 2026 14:20:50 +0000
Message-ID: <489379.c3884740849@nixpkgs.nixlore.dev>
In-Reply-To: <489379@nixpkgs.nixlore.dev>
References: <489379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489379#issuecomment-3884740849
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't I understand, isn't `bin/nheko` already a (binary) wrapper? Why is another wrapper needed?

Thanks for pointing that out. I just realized that since `$out/Applications/nheko.app/Contents/MacOS/nheko` is already a binary wrapper, using a symlink here should not run into the potential issues mentioned above.
