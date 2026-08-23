From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroncal: init at 0.7.12
Date: Sun, 23 Aug 2026 11:19:20 +0000
Message-ID: <555349.c5385721534@nixpkgs.nixlore.dev>
In-Reply-To: <555349@nixpkgs.nixlore.dev>
References: <555349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555349#issuecomment-5385721534
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are a mess on darwin (eg: need network, somehow don't use the $HOME from writableTmpHomeDir). Disabling them.
