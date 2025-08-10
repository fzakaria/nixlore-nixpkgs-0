From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto: fix fibers on static builds
Date: Sun, 10 Aug 2025 09:26:02 +0000
Message-ID: <432323.c3172498459@nixpkgs.nixlore.dev>
In-Reply-To: <432323@nixpkgs.nixlore.dev>
References: <432323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432323#issuecomment-3172498459
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Propagated build input is done by the overlay automatically. The problem is missing `Requires.private` in the pkg-config files, similar to the situation we had in Lix until recently.
