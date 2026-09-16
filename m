From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilihud: init at 0.7.1
Date: Wed, 16 Sep 2026 08:34:14 +0000
Message-ID: <558704.c5694528176@nixpkgs.nixlore.dev>
In-Reply-To: <558704@nixpkgs.nixlore.dev>
References: <558704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558704#issuecomment-5694528176
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated per the new review comments: dropped the license file installs (`meta.license` already covers it) and trimmed `pythonImportsCheck` to the modules this package actually installs.
