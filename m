From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.strings: init escapePythonBytes
Date: Fri, 05 Dec 2025 14:47:29 +0000
Message-ID: <458502.rc2592946726@nixpkgs.nixlore.dev>
In-Reply-To: <458502.rc2516149214@nixpkgs.nixlore.dev>
References: <458502@nixpkgs.nixlore.dev> <458502.rc2516149214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458502#discussion_r2592946726
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/byte-to-hex-table/default.nix b/lib/byte-to-hex-table/default.nix

I incorporated some your other feedback into this pull request so this pull request now does more things using `lib` instead of `builtins`. After doing that, I got rid of the `lib/byte-to-hex-table` directory. I moved all of the code that was in `lib/byte-to-hex-table/default.nix` into `lib/strings.nix`. I moved `lib/byte-to-hex-table/all-bytes-except-null.bin` to `lib/all-bytes-except-null.bin`. How do you think the code looks now?
