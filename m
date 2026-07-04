From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 2.1.0 -> 2.1.1
Date: Sat, 04 Jul 2026 13:53:16 +0000
Message-ID: <538375.c4882259900@nixpkgs.nixlore.dev>
In-Reply-To: <538375@nixpkgs.nixlore.dev>
References: <538375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538375#issuecomment-4882259900
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed build for syncthingtray on darwin seems unreleated to this update.
That looks like a build tooling issue, since it fails to find `atomic`.
