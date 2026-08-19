From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Wed, 19 Aug 2026 23:26:40 +0000
Message-ID: <530025.c5349222637@nixpkgs.nixlore.dev>
In-Reply-To: <530025@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#issuecomment-5349222637
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that NetBox is this annoying to upgrade between breaking versions really tells me that we should drop multi-versioning NetBox, and only have the one `pkgs.netbox`.

Yes, it's more work, but I personally would prefer that we keep multiple NetBox versions available (at least the current major version and the previous major version). That gives me some choice when to upgrade major versions and not forced into it when I upgrade NixOS versions.
