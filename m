From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/overlay: `mode` results in `fifo` pipes instead of files
Date: Tue, 18 Nov 2025 19:21:26 +0000
Message-ID: <462972.c3549221241@nixpkgs.nixlore.dev>
In-Reply-To: <462972@nixpkgs.nixlore.dev>
References: <462972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462972#issuecomment-3549221241
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So padding `mode = "0600";` magically fixes this. I don't think this is documented anywhere, and i am not sure this is expected.
