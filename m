From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] amazon-ssm-agent: use `util-linuxMinimal`
Date: Mon, 10 Nov 2025 15:12:22 +0000
Message-ID: <440327.c3512287317@nixpkgs.nixlore.dev>
In-Reply-To: <440327@nixpkgs.nixlore.dev>
References: <440327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440327#issuecomment-3512287317
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this lively at NixCon. The reason this was not merged is that this package is never installed on non-nixos OS, therefore, this is useless since `util-linux` is available on NixOS by default.
