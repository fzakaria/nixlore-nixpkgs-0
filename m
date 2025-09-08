From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: move magics to separate file
Date: Mon, 08 Sep 2025 20:02:18 +0000
Message-ID: <434136.rc2331238045@nixpkgs.nixlore.dev>
In-Reply-To: <434136.rc2330414971@nixpkgs.nixlore.dev>
References: <434136@nixpkgs.nixlore.dev> <434136.rc2330414971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434136#discussion_r2331238045
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/binfmt-magics.json b/nixos/lib/binfmt-magics.json

It's a limitation of JSON. When I was extracting the file the original comment next to it suggested a JSON file. Should I move it to a `.nix` file instead and use indented strings like it was in the original?
