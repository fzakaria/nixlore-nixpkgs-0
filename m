From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proftpd: 1.3.9d -> 1.3.9e
Date: Fri, 06 Nov 2026 11:18:38 +0000
Message-ID: <579586.c6683601912@nixpkgs.nixlore.dev>
In-Reply-To: <579586@nixpkgs.nixlore.dev>
References: <579586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579586#issuecomment-6683601912
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this proftpd release contains a regression https://github.com/proftpd/proftpd/issues/2411 with handling of OpenSSH-specific private key format leading to unexpected passphrase prompting on startup.

We need to package 1.3.9.f once it is released.
