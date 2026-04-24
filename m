From: "josh" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Fri, 24 Apr 2026 23:39:00 +0000
Message-ID: <512912.c4317047114@nixpkgs.nixlore.dev>
In-Reply-To: <512912@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#issuecomment-4317047114
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope any of the ideas I'm bringing forward right now are expressed in a way that someone else understands what I mean by that, and why I think it's a good idea.

I'm glad you think so. I've been hesitant to propose the big move of switching to actually using the upstream units for everyone. I've been using them in my personal cluster and it's working well. We'll see if we get more support around this idea. It would definitely simplify the amount of NixOS module code needed for `services.ceph`.
