From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snagboot: 2.4 -> 2.6.1
Date: Sat, 16 May 2026 02:34:28 +0000
Message-ID: <520699.c4465194148@nixpkgs.nixlore.dev>
In-Reply-To: <520699@nixpkgs.nixlore.dev>
References: <520699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520699#issuecomment-4465194148
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kyehn — you handled the previous 2.2 -> 2.4 bump; would you have a moment to review? The notable change is that upstream now requires `pyfatfs` at runtime (added to dependencies). Build passes and `snagrecover --version` reports `Snagboot v2.6.1`. Thanks!
