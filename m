From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] openbao: 2.3.1 -> 2.3.2
Date: Fri, 08 Aug 2025 21:45:37 +0000
Message-ID: <432105.r3102206564@nixpkgs.nixlore.dev>
In-Reply-To: <432105@nixpkgs.nixlore.dev>
References: <432105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432105#pullrequestreview-3102206564
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

~~~bash
# nix-build -A openbao.tests --system x86_64-linux
/nix/store/128myjag7ngzgb300gzqiz5ynf2z161k-vm-test-run-openbao

# nix-build -A openbao.tests --system aarch64-linux
/nix/store/x3sd4y45vfb8kx0mgw7civj35dydwnh9-vm-test-run-openbao
~~~

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
