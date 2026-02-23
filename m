From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sacnview: init at v3.0.0-beta.2
Date: Mon, 23 Feb 2026 01:23:44 +0000
Message-ID: <491093.c3942093655@nixpkgs.nixlore.dev>
In-Reply-To: <491093@nixpkgs.nixlore.dev>
References: <491093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491093#issuecomment-3942093655
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One submodule is https://github.com/BLAKE2/BLAKE2/tree/54f4faa4c16ea34bcd59d16e8da46a64b259fc07 — we might wanna de-vendor that. I don't think the required components are packaged as-is in nixpkgs, but maybe libb2 could work?
