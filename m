From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/adguardhome: fix port/host being ignored without changing settings
Date: Mon, 28 Sep 2026 13:41:52 +0000
Message-ID: <567875.c5871075071@nixpkgs.nixlore.dev>
In-Reply-To: <567875@nixpkgs.nixlore.dev>
References: <567875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567875#issuecomment-5871075071
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think, instead of making this even more complex, adding another workarround ("digging the hole deeper") I'd rather the old config-format be dropped and finish the migration to RFC42 style instead.
