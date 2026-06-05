From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Fri, 05 Jun 2026 20:16:19 +0000
Message-ID: <494239.c4635171592@nixpkgs.nixlore.dev>
In-Reply-To: <494239@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#issuecomment-4635171592
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, the same nanobench issue that's affecting Darwin still. That would be a good fix for a different PR, I don't have any Darwin systems and fixing it is out of scope of this PR. Supposedly Tenstorrent's stack does support Darwin but won't be able to make that happen in nixpkgs anytime soon.
