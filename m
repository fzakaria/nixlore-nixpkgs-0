From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunsetr: 0.7.1 -> 0.8.0
Date: Mon, 01 Sep 2025 21:48:23 +0000
Message-ID: <439320.c3243296681@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320#issuecomment-3243296681
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did a bit more digging and I believe that to actually get this working in NixOS, there are two options:
1. create a module which sets up a systemd service bound to `After={sleep|hibernate|sleep-then-hibernate}` 
2. [ask the author](https://github.com/psi4j/sunsetr/issues/17#issuecomment-3243292935) to implement an inhibitor lock
