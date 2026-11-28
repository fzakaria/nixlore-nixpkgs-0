From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/asterisk: allow merging confFiles definitions
Date: Sat, 28 Nov 2026 08:17:14 +0000
Message-ID: <584388.c7236484768@nixpkgs.nixlore.dev>
In-Reply-To: <584388@nixpkgs.nixlore.dev>
References: <584388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584388#issuecomment-7236484768
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think this is might not be right because the order for the config files definitely matters. and a section header might affect what comes later. Ideally we'd have a structured format (with lib.writers).
