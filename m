From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ax25/mheard: init
Date: Sat, 20 Sep 2025 14:05:06 +0000
Message-ID: <440454.c3314991266@nixpkgs.nixlore.dev>
In-Reply-To: <440454@nixpkgs.nixlore.dev>
References: <440454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440454#issuecomment-3314991266
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

marking this as draft right now. That failure you observed in the test is still present like 1 in 10 times. Theres a race condition with setup of the ax25 interface. Im testing a few fixes but will let you know when its ready
