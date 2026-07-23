From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocq-core_9_3: init at 9.3+rc1
Date: Thu, 23 Jul 2026 14:16:09 +0000
Message-ID: <544800.c5059478273@nixpkgs.nixlore.dev>
In-Reply-To: <544800@nixpkgs.nixlore.dev>
References: <544800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544800#issuecomment-5059478273
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the regression of Unicoq is indeed a compatibility issue with OCaml 5.5 that has been fixed upstream (https://github.com/unicoq/unicoq/pull/113). Let’s accept it for now.
