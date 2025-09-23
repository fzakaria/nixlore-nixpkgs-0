From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sepaxml: 2.6.2 -> 2.7.0
Date: Tue, 23 Sep 2025 22:53:13 +0000
Message-ID: <441166.c3325803509@nixpkgs.nixlore.dev>
In-Reply-To: <441166@nixpkgs.nixlore.dev>
References: <441166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441166#issuecomment-3325803509
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pretix is already broken on master.

Used to build fine for me.

Bisected:

2fa5276435d632355134527a431be9de01b4f380 is the first bad commit
