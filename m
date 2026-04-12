From: "VasiliyS" <VasiliyS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: antigravity: depends on broken glibc-nolibgcc on aarch64-darwin
Date: Sun, 12 Apr 2026 13:39:35 +0000
Message-ID: <509096.c4231618470@nixpkgs.nixlore.dev>
In-Reply-To: <509096@nixpkgs.nixlore.dev>
References: <509096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509096#issuecomment-4231618470
X-GitHub-Login: VasiliyS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#507400 has indeed broken the process of building `VSCode`, commenting it out allows `darwin-rebuild` to finish without errors.
