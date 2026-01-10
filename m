From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.kernels.linux_rt_*: updates
Date: Sat, 10 Jan 2026 16:21:46 +0000
Message-ID: <478421.r3647033329@nixpkgs.nixlore.dev>
In-Reply-To: <478421@nixpkgs.nixlore.dev>
References: <478421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478421#pullrequestreview-3647033329
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, I don't think it's worth adding linux_rt_6_12. Nobody cared for roughly a year and even @Boosted-Bonobo is actually interested in 6.18.

As mentioned in https://github.com/NixOS/nixpkgs/pull/471091#pullrequestreview-3589878497, I'm :-1: on adding `linux_rt_6_18` just for having a slightly different config.

So what I'd like to see is

* Remove the update script's ability to create new files, we don't have that use-case anymore with rt being part of mainline.
* Keep the remaining updates.

Thoughts? @K900 @alyssais
