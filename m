From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: PDF conversion fails due to gotenberg version
Date: Tue, 08 Dec 2026 20:03:14 +0000
Message-ID: <598858.c7529558931@nixpkgs.nixlore.dev>
In-Reply-To: <598858@nixpkgs.nixlore.dev>
References: <598858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598858#issuecomment-7529558931
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken by https://github.com/NixOS/nixpkgs/pull/590562 / https://github.com/NixOS/nixpkgs/pull/593048, @SuperSandro2000. I don't really know what the best way here is, we cannot downgrade gotenberg for everyone, but introducing Gotenberg 8 as EOL version is also awful :/ We could wait for a paperless-ngx fix :/
