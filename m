From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrsync: init at 0.3
Date: Fri, 20 Feb 2026 06:41:55 +0000
Message-ID: <484131.rc2831646889@nixpkgs.nixlore.dev>
In-Reply-To: <484131.rc2830671639@nixpkgs.nixlore.dev>
References: <484131@nixpkgs.nixlore.dev> <484131.rc2830671639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484131#discussion_r2831646889
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrsync/default.nix b/pkgs/development/python-modules/btrsync/default.nix

The [documentation](https://btrsync.readthedocs.io/en/stable/#usage) explicitly mentions usage as a library:

> For running btrsync as a command-line utility see [CLI Usage](https://btrsync.readthedocs.io/en/stable/cli-usage.html#cli-usage).

> For importing btrsync directly into your Python programs see [API Reference](https://btrsync.readthedocs.io/en/stable/api.html#api).

Sorry, I should've explained my reasoning right away since it definitely looks like a CLI tool primarily.
