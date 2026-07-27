From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zine-ssg: init at 0.14.1
Date: Mon, 27 Jul 2026 15:55:26 +0000
Message-ID: <533116.c5093606048@nixpkgs.nixlore.dev>
In-Reply-To: <533116@nixpkgs.nixlore.dev>
References: <533116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533116#issuecomment-5093606048
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to, you can try to use the `zig.fetchDeps` pattern, e.g. like in #546296 or like I did here https://github.com/NixOS/nixpkgs/pull/546277/changes/6a8acfbba61e425a16f8ab3decf27ab1337020ca). If that works, you don't have to add the `deps.nix` file and can add `passthru.updateScript = nix-update-script { };` for bot auto updates.

If it doesn't work we can investigate and further refine `zig.fetchDeps`.
