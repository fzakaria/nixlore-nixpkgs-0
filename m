From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smllib: init at 1.7
Date: Mon, 02 Mar 2026 22:07:25 +0000
Message-ID: <490880.rc2874905551@nixpkgs.nixlore.dev>
In-Reply-To: <490880.patch.6fcf6f4cb992@nixpkgs.nixlore.dev>
References: <490880@nixpkgs.nixlore.dev> <490880.patch.6fcf6f4cb992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490880#discussion_r2874905551
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smllib/default.nix b/pkgs/development/python-modules/smllib/default.nix

Does the package have tests? If yes, add 
`nativeCheckInputs = [ pytestCheckHook ];` and all required dependencies to that same array.
If no, add `doCheck = false` with `# package has no tests`
