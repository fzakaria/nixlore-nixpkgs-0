From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 3.4.7 -> 3.5.2
Date: Wed, 29 Oct 2025 19:18:42 +0000
Message-ID: <447219.c3463434562@nixpkgs.nixlore.dev>
In-Reply-To: <447219@nixpkgs.nixlore.dev>
References: <447219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447219#issuecomment-3463434562
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also somewhat fixed discourse.plugins.discourse-ldap-auth. We _could_ also rename the attribute + derivation, but this seems quite out of order to me, so I went for the approach in 392c7197 + 28b018d
Also updated to 3.5.2.
