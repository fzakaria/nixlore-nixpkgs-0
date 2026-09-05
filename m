From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Sat, 05 Sep 2026 11:04:49 +0000
Message-ID: <559197.c5551339857@nixpkgs.nixlore.dev>
In-Reply-To: <559197@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#issuecomment-5551339857
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I moved it back to `generated.nix` and took into account your comments. The optional runtime dependencies are now suggested as comments.

Wouldn't it be a good idea for plugins that have optional dependencies to suggest them through a standardized passthru? This way downstream users could opt-in to auto-install them easily without having to dig through the plugin readme/code to figure out what optional dependencies they need?
