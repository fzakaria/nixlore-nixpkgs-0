From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lanraragi: 0.9.50 -> 0.9.60
Date: Mon, 05 Jan 2026 12:51:04 +0000
Message-ID: <464107.c3710294873@nixpkgs.nixlore.dev>
In-Reply-To: <464107@nixpkgs.nixlore.dev>
References: <464107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464107#issuecomment-3710294873
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if instead of bumping `perlPackages.TestMockModule` and causing many rebuilds we should just patch `lanraragi` to be less strict with its version requirement.
