From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSSLeay: patch for split OpenSSL outputs
Date: Thu, 11 Sep 2025 18:51:45 +0000
Message-ID: <442074.c3282243242@nixpkgs.nixlore.dev>
In-Reply-To: <442074@nixpkgs.nixlore.dev>
References: <442074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442074#issuecomment-3282243242
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand the problem correctly, I can't reproduce on linux, the built derivation seems to have the same 93 files on master and your branch. I don't currently have a mac available to test on. But at 2.5k+ rebuilds it would probably have to go to staging?
