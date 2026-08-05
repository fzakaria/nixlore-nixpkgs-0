From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks-{web,desktop}: synchronize updating gomuks-desktop with gomuks-web
Date: Wed, 05 Aug 2026 12:20:59 +0000
Message-ID: <547270.c5191643584@nixpkgs.nixlore.dev>
In-Reply-To: <547270@nixpkgs.nixlore.dev>
References: <547270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547270#issuecomment-5191643584
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I don't know what to do about the `nixpkgs-vet` check failure, perhaps @booxter, you have an idea ? Given that this piece was heavily plagiarised by your work on `podman-desktop`.

The solutions proposed by `nixpkgs-vet` don't seem ideal. What would be ideal, I guess, is deprecating the `gomuks` package (as there is `river-classic`) and expose both `-web` and `-desktop` as subpackages of a new `gomuks` package/attribute. But this is another piece of work.
