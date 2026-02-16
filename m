From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Mon, 16 Feb 2026 14:02:18 +0000
Message-ID: <485285.c3908660670@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#issuecomment-3908660670
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird
> I'm using your `container.nix`, can you give instructions on how to test this in the app? Possibly it's a user error, but this doesn't work for me, I didn't dive into the actual error:

You can't just print, you need to return a list of dict for the python node. Here's a code that'll work for both js and python that you can put in your code node: `return [{1:1}]`
