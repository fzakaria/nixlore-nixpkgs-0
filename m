From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Mon, 10 Aug 2026 23:18:23 +0000
Message-ID: <548658.c5247113374@nixpkgs.nixlore.dev>
In-Reply-To: <548658@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#issuecomment-5247113374
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you're unable to test/support darwin, consider marking it `meta.broken = stdenv.hostPlatform.isDarwin`
