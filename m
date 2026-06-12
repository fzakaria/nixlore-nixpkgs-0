From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestar: 2.21.1 -> 2.23.0
Date: Fri, 12 Jun 2026 09:50:20 +0000
Message-ID: <526578.c4689840957@nixpkgs.nixlore.dev>
In-Reply-To: <526578@nixpkgs.nixlore.dev>
References: <526578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526578#issuecomment-4689840957
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `python3Packages.cross-web` in combination with #528725. As it's primarily used for `python3Packages.cross-web` and then `netbox`, I suggest reverting this as there isn't yet a fix yet for `cross-web`.
