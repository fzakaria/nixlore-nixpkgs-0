From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrc: 2.3h -> 2.7
Date: Wed, 15 Apr 2026 16:07:51 +0000
Message-ID: <503027.c4253613216@nixpkgs.nixlore.dev>
In-Reply-To: <503027@nixpkgs.nixlore.dev>
References: <503027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503027#issuecomment-4253613216
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#510337 is how I'd like it. Setting SYSCONFDIR to $out/etc in cases like this is established practice in nixpkgs and I think it's less fragile and more idiomatic than patching in PREFIX
