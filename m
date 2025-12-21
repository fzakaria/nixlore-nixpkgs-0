From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pfgw: init at 4.1.5
Date: Sun, 21 Dec 2025 00:23:40 +0000
Message-ID: <472590.c3678238280@nixpkgs.nixlore.dev>
In-Reply-To: <472590@nixpkgs.nixlore.dev>
References: <472590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472590#issuecomment-3678238280
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script can directly replace the entire URL, or the URL can be imported from JSON or other files. If you choose to synthesize the URL in the NIX file, the update script only needs to update the version number; `nix-update` can help update the hash. If you choose to replace the URL within the update script, then you don't need to write a URL generation step in the NIX file. If you are not familiar with these tools, I suggest you don't do anything complex yet.
