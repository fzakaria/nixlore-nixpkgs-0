From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jjui: 0.9.12 -> 0.10.0
Date: Mon, 09 Mar 2026 09:46:59 +0000
Message-ID: <498113.r3914173921@nixpkgs.nixlore.dev>
In-Reply-To: <498113@nixpkgs.nixlore.dev>
References: <498113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498113#pullrequestreview-3914173921
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All seems well. jjui works. The deprecated configurations print a useful warning but do not crash the app, so this should be enough for users to slowly migrate without breaking their workflows too much (custom key bindings are ignored, but users can quickly change them).

I did not test the Lua support yet. Did you try fiddling with it?
