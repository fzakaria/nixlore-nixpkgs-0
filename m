From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: do not set server_host by default
Date: Fri, 12 Dec 2025 15:22:59 +0000
Message-ID: <469704.c3646981040@nixpkgs.nixlore.dev>
In-Reply-To: <469704@nixpkgs.nixlore.dev>
References: <469704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469704#issuecomment-3646981040
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the quick feedback, i missed that discussion and assumed that setting the option would be likely to break home-assistant deployments from 2026.06

Even if that ends up not being the case i would still suggest removing the default. 
The module forcing the option to be set to some value might be a source confusion or potential bugs going forward and it shouldnt alter the behaviour for users if they have not set a default.
