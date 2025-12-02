From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: fix cross-build
Date: Tue, 02 Dec 2025 14:28:52 +0000
Message-ID: <467142.c3602338713@nixpkgs.nixlore.dev>
In-Reply-To: <467142@nixpkgs.nixlore.dev>
References: <467142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467142#issuecomment-3602338713
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is the best way to do this, but just unsetting GOARCH like before does not work. I also considered adding an additional output to the derivation that could be used for cross-building from the buildPackages attrset.
