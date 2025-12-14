From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrokey: relax hidapi python dep to fix build
Date: Sun, 14 Dec 2025 11:40:08 +0000
Message-ID: <470692.c3650750035@nixpkgs.nixlore.dev>
In-Reply-To: <470692@nixpkgs.nixlore.dev>
References: <470692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470692#issuecomment-3650750035
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you don't run tests, the package may break at any time in case hidapi updates. Shipping a package with broken functionality is worse than failing to build.
