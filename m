From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Sat, 09 May 2026 22:30:06 +0000
Message-ID: <514498.c4413854980@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4413854980
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After being thoroughly rebuked by upstream, I found a different fix, https://github.com/NixOS/nixpkgs/pull/518515

This adjusts configuration.nix to be less pathological. It can be merged to master directly and it cuts startup times to a reasonable amount even without this patch.
