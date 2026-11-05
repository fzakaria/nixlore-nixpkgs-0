From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Thu, 05 Nov 2026 23:28:58 +0000
Message-ID: <535812.c6672222447@nixpkgs.nixlore.dev>
In-Reply-To: <535812@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#issuecomment-6672222447
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @yuannan Please confirm you are good with these changes.

LGTM. I'm not really sure if the way we are doing the patches are the best ngl. The first version was using .patch files but those were a real PITA to maintain and you were forced to create brand new patches each time. I change it to do dumb string replaces instead which should be a tiny bit more robust.

However, the patches we need to put in seems to going up as we capture more scope. I'm not sure if this is going to be a long term solution ngl.
