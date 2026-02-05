From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: set pname
Date: Thu, 05 Feb 2026 21:16:37 +0000
Message-ID: <486680.c3856261676@nixpkgs.nixlore.dev>
In-Reply-To: <486680@nixpkgs.nixlore.dev>
References: <486680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486680#issuecomment-3856261676
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's common, it's not as programmatically easy to get whether its unwrapped. Ideally, any package not containing an `unwrapped` attribute in it is an unwrapped package. This makes it so any package *could* be unwrapped. I believe there's an RFC for standardizing this. There's also a GSoC initiative for cleaning this up.
