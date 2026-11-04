From: "ignic" <ignic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] linuxPackages.it87: install module through modules_install
Date: Wed, 04 Nov 2026 10:20:17 +0000
Message-ID: <576605.c6628296535@nixpkgs.nixlore.dev>
In-Reply-To: <576605@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605#issuecomment-6628296535
X-GitHub-Login: ignic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104102017.zsyG4S9ECu2tmQTUJGuiVAqDPZXo4iS-6P9AZ-UJG24@z>

Thank you very much for the suggestion @luvvlyjude. I was not aware that the `updates` directory takes higher priority when loading modules. This also resolves my issue where, at times, the in-tree module was being loaded instead of this.
