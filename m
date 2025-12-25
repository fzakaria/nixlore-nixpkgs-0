From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-conduit: should default to rocksdb
Date: Thu, 25 Dec 2025 01:23:56 +0000
Message-ID: <473214.c3690690492@nixpkgs.nixlore.dev>
In-Reply-To: <473214@nixpkgs.nixlore.dev>
References: <473214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473214#issuecomment-3690690492
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm sorry for not replying earlier; I didn't get notified by this issue.

I don't have anything against this change and it makes sense to use "rocksdb" as the default.
The documentation that upstream provides recommends it over "sqlite" and I didn't experience any problems specifically with "rocksdb", as far as I know.

But changing a default often brings problems as people were using the old defaults and need to migrate automatically.
We might brake their current setup, without them even realising.

So I'd like to see this as the new default, but we would need to provide a smooth transition for the users.
I would need to do some testing, to know wether simply changing the value would work, or to document the necessary steps that are required. I'm not sure if or when I would do it, maybe you could help me.

Have a great day!
