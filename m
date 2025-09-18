From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Thu, 18 Sep 2025 06:49:50 +0000
Message-ID: <443122.c3305662621@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3305662621
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw for me, the main appeal was that we put the somewhat common part of the make flags into a single place which would've helped a few months ago when we had to change this and to have a way to "roll out" changes easier if something on that end changes.

I'm not sure if I've seen a single kernel module where the build was strongly tied to the rest (for zfs we have two packages for instance) which is why I was fine with the approach here. I'd also be fine with a setup-hook though.
