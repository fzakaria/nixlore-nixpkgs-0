From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet sdk_10_0_2xx: 10.0.202 -> 10.0.203
Date: Mon, 04 May 2026 17:19:06 +0000
Message-ID: <516265.c4373008375@nixpkgs.nixlore.dev>
In-Reply-To: <516265@nixpkgs.nixlore.dev>
References: <516265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516265#issuecomment-4373008375
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'd start with update.nix and only go lower level if there's a problem.  It'll take care of commit messages, and you can do all the different versions in one go with `--argstr path dotnetCorePackages`.
