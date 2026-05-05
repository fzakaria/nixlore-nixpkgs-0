From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Tue, 05 May 2026 14:13:32 +0000
Message-ID: <516854.c4380120713@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#issuecomment-4380120713
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured, it had been hanging around for a while, and it does what it does well, and it has plenty of tests, I know it is accurate to the spec.

Might be useful for some conversion tasks where formatting is not as important, (for example it is lighter than pkgs.remarshal, and we can emit lua, and you can include lua-cjson in it if you still want to just use json)
