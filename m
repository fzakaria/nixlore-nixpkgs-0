From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio-plugins: Modernise tree, add mistyttm to maintainers
Date: Tue, 08 Dec 2026 10:52:28 +0000
Message-ID: <598327.c7514609534@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327#issuecomment-7514609534
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah! thanks for catching all that [@keenanweaver](https://github.com/keenanweaver)
> 
> could I ask why the removal of strictDeps on two of the packages?

Rust and Go builders set strictDeps by default, so it's redundant to add.
