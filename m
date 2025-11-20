From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia-container-toolkit: wait for all device nodes to be present
Date: Thu, 20 Nov 2025 19:27:07 +0000
Message-ID: <452645.c3559692708@nixpkgs.nixlore.dev>
In-Reply-To: <452645@nixpkgs.nixlore.dev>
References: <452645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452645#issuecomment-3559692708
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ereslibre do you think we should revert the change for now, or do you see another easy mitigation?

@SomeoneSerge I'd like to see more evidence, but I'll keep an eye open and check @Tom94's report to see if I can reproduce somehow what he was experiencing and identify a possible fix.

We can revert if we see there are more instances of this. I have to say it's working fine for me, but I will try to reproduce...
