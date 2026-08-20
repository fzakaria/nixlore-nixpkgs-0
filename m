From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.nginx.lua.enable: can't load resty.core
Date: Thu, 20 Aug 2026 22:58:41 +0000
Message-ID: <554827.c5363080696@nixpkgs.nixlore.dev>
In-Reply-To: <554827@nixpkgs.nixlore.dev>
References: <554827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554827#issuecomment-5363080696
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed by https://github.com/NixOS/nixpkgs/pull/554357? I forgot to add the test to passthru.tests and so it regressed.
