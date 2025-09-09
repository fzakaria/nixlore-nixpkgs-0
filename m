From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Tue, 09 Sep 2025 04:48:51 +0000
Message-ID: <440963.c3268857617@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3268857617
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I understand. Then an easier way of doing this would be to change the module so that instead of causing a rebuild, the jemalloc is simply loaded into the environment by the systemd unit. That removes the need to wrap.
