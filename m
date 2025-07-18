From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-language-server: remove deletion of nonexistent file
Date: Fri, 18 Jul 2025 13:55:57 +0000
Message-ID: <426372.r3033640874@nixpkgs.nixlore.dev>
In-Reply-To: <426372@nixpkgs.nixlore.dev>
References: <426372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426372#pullrequestreview-3033640874
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix, looks good!

~~Since the bad commit was backported, it's also broken on stable too :/~~ Nevermind, on stable there's an older version of this package without the now broken `rm`

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
