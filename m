From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Wed, 06 May 2026 16:45:22 +0000
Message-ID: <514964.c4390187364@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4390187364
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They probably need to know, but IDK if they normally pin to a specific file/magic version and if they've had one of these version incompatibilities before. They'd probably need to either accept both or version test?

It looks like their test infrastructure is designed to accept multiple valid outputs for each case, so it was pretty straightforward to fix it for file 5.47. Given that that shouldn't be an issue anymore, I'd be up for trying to add a patch for file/file@c54605718190ad8fe9c25cb475f1f32ca7cd54f7 and seeing if that fixes staging.
