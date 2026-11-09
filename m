From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 0.107.79 -> 0.107.80
Date: Mon, 09 Nov 2026 00:53:19 +0000
Message-ID: <585101.c6729652585@nixpkgs.nixlore.dev>
In-Reply-To: <585101@nixpkgs.nixlore.dev>
References: <585101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585101#issuecomment-6729652585
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the build failure on Darwin it probably needs `__darwinAllowLocalNetworking = true;`
