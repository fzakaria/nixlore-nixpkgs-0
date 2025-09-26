From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: npm-deps
Date: Fri, 26 Sep 2025 03:02:00 +0000
Message-ID: <446132.c3336610138@nixpkgs.nixlore.dev>
In-Reply-To: <446132@nixpkgs.nixlore.dev>
References: <446132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446132#issuecomment-3336610138
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the issue is here:
https://github.com/knoopx/vicinae/blob/c592b1daffdbd9eb7c13da5ce1301da3c1455626/vicinae.nix#L43

Report it in that repo. (Assuming you actually use that project.)
(Another issue is that they're using this: https://github.com/knoopx/vicinae/blob/c592b1daffdbd9eb7c13da5ce1301da3c1455626/vicinae.nix#L29 - they should look into using https://nix.dev/guides/best-practices#reproducible-source-paths)
