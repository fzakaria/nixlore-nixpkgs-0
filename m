From: "gunbux" <gunbux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx-loader: init scx-loader at 1.0.16
Date: Tue, 23 Sep 2025 14:44:30 +0000
Message-ID: <445224.c3324339893@nixpkgs.nixlore.dev>
In-Reply-To: <445224@nixpkgs.nixlore.dev>
References: <445224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445224#issuecomment-3324339893
X-GitHub-Login: gunbux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked at the code again, it seems like you can configure any scheduler using the toml and it works, you just can't set it as the default sched. `scxctl` uses the same enum, which prevents you from using it to switch to any schedulers not in this enum.
