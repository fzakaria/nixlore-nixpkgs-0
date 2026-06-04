From: "Frostman" <Frostman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: 2.39.0 -> 3.3.1
Date: Thu, 04 Jun 2026 20:57:13 +0000
Message-ID: <518256.r4431419077@nixpkgs.nixlore.dev>
In-Reply-To: <518256@nixpkgs.nixlore.dev>
References: <518256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518256#pullrequestreview-4431419077
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it's fine. There are bunch of potential breaking changes

> may not work for older Unifi installations on 9.x network APIs and the earlier 10.x releases. 
> Unpoller now background refreshes data by default every 60s instead of polling the unifi API on-demand per prometheus scrape. You can restore previous behavior with interval = 0

But we currently have so old version anyways that it's not very useful already. I think it's safe to upgrade.

Reviewed-by: Frostman <Frostman@users.noreply.github.com>
