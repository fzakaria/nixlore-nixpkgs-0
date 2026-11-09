From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 22:31:07 +0000
Message-ID: <585553.c6753225305@nixpkgs.nixlore.dev>
In-Reply-To: <585553@nixpkgs.nixlore.dev>
References: <585553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553#issuecomment-6753225305
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading deps.json straight from src would be import-from-derivation, which nixpkgs doesn't allow, so i copied it next to package.nix instead. I was planning to add a passthru.updateScript that copies it over on each bump, but i wanted to get the package working and merged first.
