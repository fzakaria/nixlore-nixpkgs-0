From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/blackbox-exporter: migrate to rfc42
Date: Sat, 11 Oct 2025 12:10:57 +0000
Message-ID: <448852.c3393249366@nixpkgs.nixlore.dev>
In-Reply-To: <448852@nixpkgs.nixlore.dev>
References: <448852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448852#issuecomment-3393249366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a problem as long as some code is added to handle such secrets. There's a lot of modules injecting secrets into a templated config in `ExecStartPre`.
