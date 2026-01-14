From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Wed, 14 Jan 2026 05:04:53 +0000
Message-ID: <478773.c3747752322@nixpkgs.nixlore.dev>
In-Reply-To: <478773@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#issuecomment-3747752322
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm actually liking this option better, because it doesn't add gtk3 as a dependency of OpenSSH, which runs in contexts that wouldn't need or want a gtk3 askpass helper.
