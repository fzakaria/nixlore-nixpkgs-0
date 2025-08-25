From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haproxy: enable transparent proxy
Date: Mon, 25 Aug 2025 20:48:13 +0000
Message-ID: <436718.c3221697834@nixpkgs.nixlore.dev>
In-Reply-To: <436718@nixpkgs.nixlore.dev>
References: <436718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436718#issuecomment-3221697834
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should already be enabled, are these changes really necessary?

According to [the HAProxy Makefile](https://github.com/haproxy/haproxy/blob/master/Makefile), it is automatically enabled on the linux-glibc target, which is used on NixOS.
