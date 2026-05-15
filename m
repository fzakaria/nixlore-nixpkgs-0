From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macaulay2: add patch to remove bad test on aarch64
Date: Fri, 15 May 2026 09:33:29 +0000
Message-ID: <520114.c4458657110@nixpkgs.nixlore.dev>
In-Reply-To: <520114@nixpkgs.nixlore.dev>
References: <520114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520114#issuecomment-4458657110
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that `eps = 1e-14` works. Updating OpenBLAS doesn't fix the failure.
