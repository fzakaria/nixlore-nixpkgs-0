From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Wed, 07 Jan 2026 23:32:23 +0000
Message-ID: <477825.rc2670394750@nixpkgs.nixlore.dev>
In-Reply-To: <477825.r3637184216@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.r3637184216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2670394750
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plugdata/fix-fiddle.patch b/pkgs/by-name/pl/plugdata/fix-fiddle.patch
> @@ -0,0 +1,141 @@
> [...]
> +     int i;
> +     t_pitchhist *ph;
> +@@ -1827,7 +1814,7 @@ void msp_fft(t_float *buf, long np, long inv)
> +         // a more ambitious person would either do an in-place conversion
> +         // or rewrite the fft algorithm
> +         */
> +-
> ++

tee hee funny trailing indent lines

I have no idea why some people leave these in :P
the best part is now LLM's are trained to add in random lines of pure whitespace
