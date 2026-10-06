From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.9.0 -> 2.10.0, unbreak cuda build
Date: Tue, 06 Oct 2026 07:29:08 +0000
Message-ID: <568229.c6011534491@nixpkgs.nixlore.dev>
In-Reply-To: <568229@nixpkgs.nixlore.dev>
References: <568229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568229#issuecomment-6011534491
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah should have checked for other PRs first ... OK, I guess then Torch indeed is limiting us here. I've tried the patch to reduce the binary footprint in the 2.9.0 release but that doesn't help in 2.9.0. I guess in this case I will close this PR and leave this issue for #497675
