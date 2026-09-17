From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_12: 12.3.4 -> 12.4.2
Date: Thu, 17 Sep 2026 22:19:09 +0000
Message-ID: <563529.c5721989147@nixpkgs.nixlore.dev>
In-Reply-To: <563529@nixpkgs.nixlore.dev>
References: <563529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563529#issuecomment-5721989147
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/pull/14824 broke our builds, I just removed the cargo config change to fix it.
In order to keep using their cargo config, probably we'd need to build the final pnpm 12 using a bootstrapped pnpm 12, right now that sounds overkill.
