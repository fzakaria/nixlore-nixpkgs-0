From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2026.8.6 -> 2026.9.1
Date: Mon, 07 Sep 2026 11:35:01 +0000
Message-ID: <559539.c5570018640@nixpkgs.nixlore.dev>
In-Reply-To: <559539@nixpkgs.nixlore.dev>
References: <559539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559539#issuecomment-5570018640
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@konradmalik thanks. That's weird, I had managed to build mise on a macOS runner, I don't know what the failure is. Thanks for the heads-up about nixpkgs-review-gha, I'll try it myself. In the meantime, do you mind posting the logs for the last build? I can't seem to see anything besides just that it failed. On my end, the tests that were failing were related to sandbox-exec, but I've disabled them in https://github.com/NixOS/nixpkgs/commit/8c02603bc34b0f3ee91e40c68b5ca71b546e5eea
