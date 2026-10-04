From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Sun, 04 Oct 2026 10:38:44 +0000
Message-ID: <562660.c5979096863@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-5979096863
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, your reason to do this was to reduce the closure size, so unless llvm .dev/.lib gets split that means you'd rather not do dynamic linking?

My systems that have bcc also have bpftrace which is already dynamically linked to llvm, so from my (user) point of view switching to dynamic linking would reduce my system's closure size (by about 140MB), but I can understand that someone who's not already bringing in llvm would prefer bloating bcc itself by doing static linking...

Anyway, ok for nobody working on it, I've run out of time for today but I'll open an issue later just to track the issue
