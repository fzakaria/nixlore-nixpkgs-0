From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cleanuparr: init at 2.10.12
Date: Tue, 13 Oct 2026 12:23:06 +0000
Message-ID: <561246.c6145450767@nixpkgs.nixlore.dev>
In-Reply-To: <561246@nixpkgs.nixlore.dev>
References: <561246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561246#issuecomment-6145450767
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am genuinley so confused. If I add `nodejs.python` or just `python3`, the derivation lists python as being contained in the native build inputs, same for when they're both present. I also just haven't been able to reproduce it locally with my fix in place? I am also having to build it as emulated aarch64 on an x86-64 CPU. It builds just fine on my end, and thats bizarre cause nix was supposed to fix that :')
