From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: fix stop handling and firewall ports
Date: Tue, 10 Nov 2026 01:36:44 +0000
Message-ID: <563182.c6756411540@nixpkgs.nixlore.dev>
In-Reply-To: <563182@nixpkgs.nixlore.dev>
References: <563182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563182#issuecomment-6756411540
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @aanderse and @nikolaiser for reviewing!

I've put ports 8088 and 8843 into a new option `openFirewallPortalPorts`. It's a bit ugly to have two ports duplicated accross options, but I think this is the cleanest way to handle it!?
