From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 26.1.6 -> 26.2.0
Date: Thu, 06 Aug 2026 05:18:45 +0000
Message-ID: <549744.c5200680564@nixpkgs.nixlore.dev>
In-Reply-To: <549744@nixpkgs.nixlore.dev>
References: <549744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549744#issuecomment-5200680564
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now AFAICT it's primarily to work around issues shipped in LLVM 22, which is now EOL upstream and won't get fixed otherwise. We will hopefully skip 22 and jump straight to 23.
