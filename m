From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.9.10 -> 2025.11.6
Date: Wed, 15 Oct 2025 05:29:15 +0000
Message-ID: <451589.c3404579992@nixpkgs.nixlore.dev>
In-Reply-To: <451589@nixpkgs.nixlore.dev>
References: <451589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451589#issuecomment-3404579992
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests on Darwin are only failing when the sandbox is on. When it's off they're ok. It's been like that for quite some time.

Borg is failing because my passthrough test for 'usage' is failing. I'm pretty sure it just needs this PR https://github.com/NixOS/nixpkgs/issues/451692 because there were changes in 'usage' script in mise. Will confirm this later.

Tl;dr I think this can be merged.
