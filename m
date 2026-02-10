From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: set config group for service user
Date: Tue, 10 Feb 2026 17:48:11 +0000
Message-ID: <484438.c3879774781@nixpkgs.nixlore.dev>
In-Reply-To: <484438@nixpkgs.nixlore.dev>
References: <484438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484438#issuecomment-3879774781
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe instead we should not automatically create a `(redisName <name>)` user (or a `(redisName <name>)` group) unless *both* `cfg.servers.<name>.user` and `cfg.servers.<name>.group` equal `redisName <name>`.
