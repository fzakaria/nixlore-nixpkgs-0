From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: 0.9.1 -> 0.9.2, fix build on gcc15+
Date: Sun, 11 Jan 2026 09:39:25 +0000
Message-ID: <477825.rc2679385890@nixpkgs.nixlore.dev>
In-Reply-To: <477825.rc2670394750@nixpkgs.nixlore.dev>
References: <477825@nixpkgs.nixlore.dev> <477825.rc2670394750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477825#discussion_r2679385890
X-GitHub-Login: gepbird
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

Would be nice if you could remove the whitespace changes, not a blocker.
