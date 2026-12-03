From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dartHooks.dartFixupHook: fix LD_LIBRARY_PATH quoting
Date: Thu, 03 Dec 2026 14:40:01 +0000
Message-ID: <596702.c7381827392@nixpkgs.nixlore.dev>
In-Reply-To: <596702@nixpkgs.nixlore.dev>
References: <596702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596702#issuecomment-7381827392
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix, but apparently I caused an additional type of breakage - https://github.com/NixOS/nixpkgs/pull/597053/ has this fix plus the others.
