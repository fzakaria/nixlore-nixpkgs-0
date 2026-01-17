From: "gigamonster256" <gigamonster256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Sat, 17 Jan 2026 02:34:18 +0000
Message-ID: <479132.r3673405283@nixpkgs.nixlore.dev>
In-Reply-To: <479132@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#pullrequestreview-3673405283
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

you should be able to remove the tauri.conf.json shananagains by using the built in config merging (later takes precedence) and --no-sign also disables the auto-updater
