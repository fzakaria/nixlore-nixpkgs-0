From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ursadb: fix build with cmake4
Date: Mon, 20 Oct 2025 14:16:43 +0000
Message-ID: <453814.c3422280554@nixpkgs.nixlore.dev>
In-Reply-To: <453814@nixpkgs.nixlore.dev>
References: <453814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453814#issuecomment-3422280554
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed it to linux-only and broken on aarch64-linux, since it was marked as broken on darwin for a long time already.
