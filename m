From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: built without Lua support on aarch64-darwin since apple-sdk_26 26.5
Date: Tue, 28 Jul 2026 13:55:23 +0000
Message-ID: <540900.c5105062253@nixpkgs.nixlore.dev>
In-Reply-To: <540900@nixpkgs.nixlore.dev>
References: <540900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540900#issuecomment-5105062253
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that #540913 has been merged, Hydra builds on `staging` should fail if `pandoc` is built without supporting both `server` and `lua` features
