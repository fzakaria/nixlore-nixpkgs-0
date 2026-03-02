From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: actually support AVIF/HEIF/JXL on Darwin
Date: Mon, 02 Mar 2026 20:51:18 +0000
Message-ID: <495677.c3986846396@nixpkgs.nixlore.dev>
In-Reply-To: <495677@nixpkgs.nixlore.dev>
References: <495677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495677#issuecomment-3986846396
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is {aarch64/x86_64}-linux helpful here? :D

As you can see, it doesn't even trigger a rebuild on Linux (`rebuild-linux: 0`) and ofborg just downloaded the package from the cache...
