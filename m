From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raxml: fix build with gcc15
Date: Fri, 27 Mar 2026 07:54:35 +0000
Message-ID: <503688.c4140823297@nixpkgs.nixlore.dev>
In-Reply-To: <503688@nixpkgs.nixlore.dev>
References: <503688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503688#issuecomment-4140823297
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, not sure why it tries to build `phylophlan`. I fixed `raxml` and `mafft` to fix `phylophlan`, which now builds just fine.
