From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nidhogg-nvim: move to non-generated
Date: Mon, 19 Jan 2026 20:43:10 +0000
Message-ID: <481439.c3770065453@nixpkgs.nixlore.dev>
In-Reply-To: <481439@nixpkgs.nixlore.dev>
References: <481439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481439#issuecomment-3770065453
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The benefits to switching are still unclear (to me at least)

There is a "Feature comparison" section in https://github.com/NixOS/nixpkgs/pull/380691, which describes the pros and cons. I also just cleaned up the description

> Relying on an out-of-tree library while we currently have a self-contained vendor script that seems to work fine, looks like a downgrade

I don't really see a difference. Relying on a script, which can only be understood by LLM, because of the spaghetti mess, is a much bigger downside to me.

> The PR is massive and we are all surely short on time

If you remove the commit that replaces generated files, it is +295 -243 lines
