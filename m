From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/buildLinux: remove forced `CONFIG_MODULES=y`
Date: Sat, 21 Feb 2026 15:09:22 +0000
Message-ID: <492153.r3835626761@nixpkgs.nixlore.dev>
In-Reply-To: <492153@nixpkgs.nixlore.dev>
References: <492153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492153#pullrequestreview-3835626761
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think the problem is that this value to exist is expected by some other parts of the packaging as you can see from the eval errors.

I'm currently experimenting with a colleague on better ways to deal with the kernel config in nixpkgs which hopefully allows us to drop this restriction at some point.
