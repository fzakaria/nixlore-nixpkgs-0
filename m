From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Thu, 23 Apr 2026 08:54:20 +0000
Message-ID: <512536.c4303059065@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4303059065
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for darwin you could add
` __darwinAllowLocalNetworking = true;` as it seems like the tests are mocking a server I think the nix sandboxing is blocking that  connectivity on darwin machines.
