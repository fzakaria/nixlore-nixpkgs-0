From: "wra-bradshaw" <wra-bradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: fix typo in dependency webrtc-sys
Date: Sun, 07 Jun 2026 01:54:28 +0000
Message-ID: <527819.c4641086009@nixpkgs.nixlore.dev>
In-Reply-To: <527819@nixpkgs.nixlore.dev>
References: <527819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527819#issuecomment-4641086009
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey thanks so much for this reply!
it caused me to dig a bit deeper. is your nix store case insensitive per chance?
that would explain why i'm having trouble.

i would imagine the upstream fix is just incidental then, or someone at openai also has a case sensitive fs.

happy for you to classify this as a me problem and close, but this would be nice for all us case sensitive darwin nix store users (which is *maybe* 10 people).
