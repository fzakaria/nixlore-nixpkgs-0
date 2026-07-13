From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: karere: need to manually set GST_PLUGIN_PATH_1_0 environment variable to make it not crash all the time and enable audio
Date: Mon, 13 Jul 2026 12:12:01 +0000
Message-ID: <539711.c4957800966@nixpkgs.nixlore.dev>
In-Reply-To: <539711@nixpkgs.nixlore.dev>
References: <539711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539711#issuecomment-4957800966
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange, the packages you include with the env var should already be included on unstable: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ka/karere/package.nix#L57-L61
