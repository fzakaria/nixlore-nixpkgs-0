From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: use Lua 5.5
Date: Mon, 05 Oct 2026 15:33:19 +0000
Message-ID: <570530.c5997695187@nixpkgs.nixlore.dev>
In-Reply-To: <570530@nixpkgs.nixlore.dev>
References: <570530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570530#issuecomment-5997695187
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... I forgot about the `5.5` alias change, too... if we keep `lua` around, this might not be needed if we just bump the default `lua` alias to point at 5.5... but part of me wants to change references in tree to be explicit to the known API support instead of just saying `lua`
