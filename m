From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.34.0 -> 0.43.1
Date: Thu, 20 Nov 2025 13:52:00 +0000
Message-ID: <458544.c3558180985@nixpkgs.nixlore.dev>
In-Reply-To: <458544@nixpkgs.nixlore.dev>
References: <458544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458544#issuecomment-3558180985
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leiserfg Yep, I have it on local with TMPDIR and 0.42.2, but there's a failing test that I'm trying to discuss with upstream: https://github.com/facebook/pyrefly/pull/1630

Once we figure that out, I'll update to 0.42.2 (or whatever is the latest at the time).

Edit: I pushed my changes to check the Linux build, and... it's still failing, even with the TMPDIR: <https://github.com/NixOS/nixpkgs/pull/458544/checks?check_run_id=55954793835>
