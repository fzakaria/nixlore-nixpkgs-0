From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: init at 0.58.3
Date: Mon, 02 Feb 2026 19:30:00 +0000
Message-ID: <486230.c3837182540@nixpkgs.nixlore.dev>
In-Reply-To: <486230@nixpkgs.nixlore.dev>
References: <486230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486230#issuecomment-3837182540
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any reason why you didn't use https://github.com/badlogic/pi-mono/blob/main/package-lock.json ?

I don't have a lot of experience packaging npm packages, so I just copied what I could from [claude-code](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/cl/claude-code) which uses a separate package-lock.json. Looking at [the repo](https://github.com/badlogic/pi-mono/tree/main/packages/coding-agent) it is using a mono-repo, so I also thought it would be harder to use fetchGithub, but perhaps I am mistaking. If you think it's better to change it, I can give it a try.
