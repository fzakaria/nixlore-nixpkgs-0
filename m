From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/websurfx: init module
Date: Thu, 29 Jan 2026 17:33:10 +0000
Message-ID: <471684.c3819190837@nixpkgs.nixlore.dev>
In-Reply-To: <471684@nixpkgs.nixlore.dev>
References: <471684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471684#issuecomment-3819190837
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've changed following things:

- The `openFirewall` option now opens websurfx's tcp port
- redis now includes the settings cleaner
- `serciceConfig.ExecStartPre -> preStart`, `serviceConfig.ExecStart -> script`\
The service failed to start with the serviceConfig stuff, maybe I did something wrong in the testing?
- If redis is enabled and uses the same port as the webserver, the user will get notified when building their system.

Have a great day!

Edit: I've retriggered the tests by closing and opening this PR. I have no idea, why "PR / Bot / run" fails...
Edit 2: All checks are passing now. (I still don't know why, probably not related to this PR directly.)
