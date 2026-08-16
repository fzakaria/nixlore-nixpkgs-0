From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makeSetupHook: use explicit substitution and enable structuredAttrs
Date: Sun, 16 Aug 2026 10:36:37 +0000
Message-ID: <552708.c5306995654@nixpkgs.nixlore.dev>
In-Reply-To: <552708@nixpkgs.nixlore.dev>
References: <552708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552708#issuecomment-5306995654
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I missed that this is a kind-of-duplicate of https://github.com/NixOS/nixpkgs/pull/548713 .

I prefer straight up enabling `__structuredAttrs` to move towards having it enabled in nixpkgs globally. I'm also not a fan of the list of variables that are automagically substituted in the previous PR.
