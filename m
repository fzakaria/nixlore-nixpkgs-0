From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picotool: 2.1.1 -> 2.2.0-a4
Date: Fri, 10 Oct 2025 21:13:51 +0000
Message-ID: <450680.c3392324849@nixpkgs.nixlore.dev>
In-Reply-To: <450680@nixpkgs.nixlore.dev>
References: <450680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450680#issuecomment-3392324849
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package build is broken by `mbedtls_2`. This is not obvious, as the source of that package is passed into the picotool build. I also opened a PR to mark `mbedtls_2` as vulnerable, as it's not maintained anymore and is a library with security impact: #450688
