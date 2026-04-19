From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages: fix evaluation in cross
Date: Sun, 19 Apr 2026 03:39:10 +0000
Message-ID: <511302.c4275102931@nixpkgs.nixlore.dev>
In-Reply-To: <511302@nixpkgs.nixlore.dev>
References: <511302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511302#issuecomment-4275102931
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uninsane I was able to confirm that marksman now evaluates without any changes, but I haven't tested anything else.

I'll have to make sure we have some sort of test for this.
