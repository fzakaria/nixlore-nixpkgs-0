From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sat, 29 Nov 2025 07:29:28 +0000
Message-ID: <465624.c3591144390@nixpkgs.nixlore.dev>
In-Reply-To: <465624@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#issuecomment-3591144390
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave this a quick try, I see that the commit hash is not showing up for the tool, not sure if it works on other distro the same way : 
`pspy - version: 1.2.1 - Commit SHA:`

I saw that the build upstream adds this `-X main.commit=${BUILD_SHA}` in order for it to work.

Testing on the same NixOS machine but having moved the binary to `/run/user/$UID`, this does execute all well and works as intended.
