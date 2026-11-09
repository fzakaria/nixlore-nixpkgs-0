From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.system.build.toplevel: Make assertions lazier
Date: Mon, 09 Nov 2026 19:14:07 +0000
Message-ID: <540403.c6749022362@nixpkgs.nixlore.dev>
In-Reply-To: <540403@nixpkgs.nixlore.dev>
References: <540403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540403#issuecomment-6749022362
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit https://github.com/NixOS/nixpkgs/pull/540403/commits/cdecdcd3730147928afd1a8037c5ea8d847bc098 to fix the `nix flake check` regression in Eelco's original patch. It adds a `nixosToplevel` type which is similar `types.package` but unique for this purpose of bridging nix flake show and check.
