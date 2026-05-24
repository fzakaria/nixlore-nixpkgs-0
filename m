From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks-packages-updater: normalize license metadata
Date: Sun, 24 May 2026 19:48:59 +0000
Message-ID: <523736.c4529787886@nixpkgs.nixlore.dev>
In-Reply-To: <523736@nixpkgs.nixlore.dev>
References: <523736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523736#issuecomment-4529787886
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual duplicated code is very small and the list we have here contains stuff unique to luarocks license strings. But, theoretically we could move the logic/list into the nixpkgs-plugin-updater lib. It's basically a lookup list that is kinda duplicated and the method is just a table accessor, really. So, I don't know how much of a win it would be to centralize.
