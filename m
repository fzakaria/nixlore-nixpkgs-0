From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] squid: 7.0.1 -> 7.1
Date: Sat, 04 Oct 2025 23:31:56 +0000
Message-ID: <448675.c3368603025@nixpkgs.nixlore.dev>
In-Reply-To: <448675@nixpkgs.nixlore.dev>
References: <448675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448675#issuecomment-3368603025
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I'm overlooking something but is including 9def1558936ad1d84408cb74bcc45f034fdc25dc required?

The version bump removed the explicit `installPhase` so this seems unnecessary.
