From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: eval error when using `keepDebugInfo`
Date: Tue, 14 Apr 2026 12:01:23 +0000
Message-ID: <509863.c4243699614@nixpkgs.nixlore.dev>
In-Reply-To: <509863@nixpkgs.nixlore.dev>
References: <509863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509863#issuecomment-4243699614
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected the test case and it came up with the first bad commit being dd770cc211b9de60c5c6bb116f0b01d608661889. I am unsure why this commit would cause the error in my original report, as it looks perfectly reasonable¹.

¹ The only potential confusion is the name `finalAttrs` which should have been `prevAttrs` as fixed later by 8da01484cdbedac6d556976635329fadab694cd3.
