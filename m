From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-language-server: 0.14.28 -> 0.14.29
Date: Tue, 16 Jun 2026 02:12:14 +0000
Message-ID: <531212.c4714206460@nixpkgs.nixlore.dev>
In-Reply-To: <531212@nixpkgs.nixlore.dev>
References: <531212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531212#issuecomment-4714206460
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

turns out the src of the pnpm fetcher was different than the one used by the build command, it detected that and started pulling dependencies on its own, one inherit added and it works!
