From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] (Part 4) various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Tue, 11 Aug 2026 12:41:20 +0000
Message-ID: <481640.c5253297048@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640#issuecomment-5253297048
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested that the nixos tests pass for the modules that come with one, and tried to be careful with the ones that don't. I also made sure to check for eval errors. But I have not set up each service individually to check.
