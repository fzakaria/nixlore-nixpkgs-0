From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blesh: No keyboard input after latest updates
Date: Sat, 27 Jun 2026 01:28:05 +0000
Message-ID: <535733.c4814552907@nixpkgs.nixlore.dev>
In-Reply-To: <535733@nixpkgs.nixlore.dev>
References: <535733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535733#issuecomment-4814552907
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also checked x86_64-linux. The substituted output is broken there as well: the generated decode.cmap/decode.bind hashes are empty. A forced local rebuild on x86_64-linux fills the hashes correctly.

On the other hand, the substituted aarch64-darwin build has the hashes filled in correctly. So this seems to affect the Linux substituted outputs, but not local Linux rebuilds or the Darwin substitute.

This is really a mystery.
