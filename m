From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Sun, 31 May 2026 20:10:51 +0000
Message-ID: <487367.c4587942190@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#issuecomment-4587942190
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My netbird dashboard is broken at the moment, and I came across this when trying to fix it. Thought I'd chip in regarding the traefik configuration.

I've written the code that eventually became #490985, which is a WIP redesign to the traefik module. As you said it's probably best to leave adding a traefik proxy option to the netbird module for a separate PR; I would also recommend waiting until the aforementioned PR is merged as well. I can give pointers on how to write the traefik config in a way that takes advantage of some of the new features coming up, since the approach will be a little different.

As far as the actual traefik options, this should have the options you need: https://docs.netbird.io/selfhosted/external-reverse-proxy#combined-container-setup-v0-65-0
Just so there's a direct link when the time comes.
