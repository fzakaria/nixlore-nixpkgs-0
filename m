From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: Only test package on x86_64-linux
Date: Wed, 03 Dec 2025 09:28:23 +0000
Message-ID: <467235.c3605889852@nixpkgs.nixlore.dev>
In-Reply-To: <467235@nixpkgs.nixlore.dev>
References: <467235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467235#issuecomment-3605889852
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We know that this is a general issue, and it should be resolved at the top level or somewhere in ofborg. It makes no sense if people are raising it everywhere, only increasing our workload. Furthermore, ofborg cannot run it, but hydra can, so there is no need to disable it.
