From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: Quotes arround environment variable are misinterpreted.
Date: Mon, 23 Feb 2026 17:04:54 +0000
Message-ID: <490489.c3946046907@nixpkgs.nixlore.dev>
In-Reply-To: <490489@nixpkgs.nixlore.dev>
References: <490489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490489#issuecomment-3946046907
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not impacting how secrets work, homepage will replace it regardless of the quoting type so... aside from aestethics, is this causing you problems @matdegg ? 
@parthiv-krishna authelia has nested quotes and function calls, homepage can only contain environment variable names or the placeholder stays in place

I think the issue can be closed if there are no problems with the single quotes
