From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-server: 6.15.0 -> 6.19.1
Date: Fri, 20 Feb 2026 08:10:53 +0000
Message-ID: <492316.c3932312355@nixpkgs.nixlore.dev>
In-Reply-To: <492316@nixpkgs.nixlore.dev>
References: <492316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492316#issuecomment-3932312355
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if you should add `disabled = pythonAtLeast "3.14";` for `devpi-ldap`.
