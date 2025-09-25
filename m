From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:53:49 +0000
Message-ID: <446056.c3334849223@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334849223
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ghostty 1.2 _is_ on Zig 0.14, though. 1.1.3 wouldn't work for sure

Hmm, yeah I was building 1.1.3. I think I forgot to update my clone before making the PR, though I don't get any conflicts. However, the base of this PR uses 0.14 and it fails on my 128 core Ampere.
