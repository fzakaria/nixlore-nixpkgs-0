From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Mon, 04 May 2026 09:17:07 +0000
Message-ID: <500035.c4369720238@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4369720238
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you cannot trust the filesystem to accurately report errors (it didn't tell you that it failed to copy the file) why do you trust it to accurately report the file size? To me that would be the same failure mode.

Because the system reported a file size 0 bytes. The more checks, the more chances you have to detect a problem.
Reliable systems are all based on many levels of error checking. For example, without heavy use of error detection and correction codes digital wireless communication would not even exist.
