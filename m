From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Sat, 05 Sep 2026 15:30:03 +0000
Message-ID: <559197.c5552835406@nixpkgs.nixlore.dev>
In-Reply-To: <559197@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#issuecomment-5552835406
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be a good idea for plugins that have optional dependencies to suggest them through a standardized passthru? This way downstream users could opt-in to auto-install them easily without having to dig through the plugin readme/code to figure out what optional dependencies they need?

If you have any ideas on how to implement this, and it would be easier than just adding packages to `home.packages`, please do open an issue. Users would still need to look into the README to know how to configure a plugin
