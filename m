From: "BlueRaccoonTech" <BlueRaccoonTech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma-admin-fe: add distutils to build inputs
Date: Fri, 18 Jul 2025 17:03:20 +0000
Message-ID: <426287.c3090106943@nixpkgs.nixlore.dev>
In-Reply-To: <426287@nixpkgs.nixlore.dev>
References: <426287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426287#issuecomment-3090106943
X-GitHub-Login: BlueRaccoonTech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply. As far as it not being reproducible for you - that's interesting.

I know I've tried it in an LXC container. I think I tried it in a VM as well, but as I think it through I might be wrong there. I tried building it under NixOS 24.11 and 25.05 but it failed to build on both.

I am using a few custom packages/modules so I won't knock the possibility of those causing issues. I'll try building it in a different install on a fresh VM with no modifications and see what happens.
