From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add warning about cfg.package
Date: Tue, 04 Aug 2026 16:26:47 +0000
Message-ID: <549200.c5181830126@nixpkgs.nixlore.dev>
In-Reply-To: <549200@nixpkgs.nixlore.dev>
References: <549200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549200#issuecomment-5181830126
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is IFD and also unnecessary. If you override the package badly enough that the file structure changes, you can't expect things to continue working.
