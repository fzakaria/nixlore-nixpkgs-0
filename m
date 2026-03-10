From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Tue, 10 Mar 2026 08:55:07 +0000
Message-ID: <496407.c4029707578@nixpkgs.nixlore.dev>
In-Reply-To: <496407@nixpkgs.nixlore.dev>
References: <496407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496407#issuecomment-4029707578
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Sure I can do that

@philocalyst You said it threw an apropos error. Do you have your system configured to generate a manpage cache? If you're using home-manager that's the `programs.man.generateCaches` option. It looks like nix-darwin doesn't have its own equivalent here.
