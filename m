From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: fix unneccessary reloads
Date: Thu, 05 Feb 2026 07:59:19 +0000
Message-ID: <483139.c3851653898@nixpkgs.nixlore.dev>
In-Reply-To: <483139@nixpkgs.nixlore.dev>
References: <483139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483139#issuecomment-3851653898
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot this issue was a thing https://github.com/NixOS/nixpkgs/issues/246611.

`home-manager` uses `sd-switch`, which properly reloads user services on rebuild, unlike NixOS user services.

P.S. I edited my original comment to limit confusion about this issue, sorry for the noise.
