From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.32.6 -> 2.33.7
Date: Tue, 11 Aug 2026 07:01:18 +0000
Message-ID: <551097.c5250045530@nixpkgs.nixlore.dev>
In-Reply-To: <551097@nixpkgs.nixlore.dev>
References: <551097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551097#issuecomment-5250045530
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@applePrincess, yeah. I suppose it is intentional. According to [this](https://github.com/NixOS/nixpkgs/blob/591ba54809343c664976927590c21a9cd7f0b5dc/nixos/modules/services/misc/n8n.nix#L167)`internal` is a default behavior. And there is no option to disable the runners at all. My thought that we could leave it as is. Previous versions, I suppose, passed this test as they did not have such strict error throw behavior
