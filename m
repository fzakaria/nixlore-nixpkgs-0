From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Anydesk: 8.1.0 -> 8.1.1, fix build
Date: Mon, 23 Nov 2026 18:55:51 +0000
Message-ID: <591447.c7110853805@nixpkgs.nixlore.dev>
In-Reply-To: <591447@nixpkgs.nixlore.dev>
References: <591447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591447#issuecomment-7110853805
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed everything except number 4, because my editor alerted me that those were unused imports to the derivation. It would have been optimized away by the interpreter, which makes the removal of the unused imports basically clutter-removal, which does not require a mention of removal imo
