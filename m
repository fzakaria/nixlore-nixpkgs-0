From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: 0.19.1 -> 0.20.1
Date: Wed, 25 Nov 2026 04:16:53 +0000
Message-ID: <592664.c7152698647@nixpkgs.nixlore.dev>
In-Reply-To: <592664@nixpkgs.nixlore.dev>
References: <592664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592664#issuecomment-7152698647
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.20.0 has kind of a nasty bug: https://github.com/lennart-k/rustical/issues/312

Should probably just skip this one, because it will end up silently corrupting data and doesn't get automatically fixed in the latest version. It's fixed in 0.20.1.
