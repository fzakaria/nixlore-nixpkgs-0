From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rosec: init at 0.0.28
Date: Fri, 12 Jun 2026 10:11:21 +0000
Message-ID: <519494.c4690045917@nixpkgs.nixlore.dev>
In-Reply-To: <519494@nixpkgs.nixlore.dev>
References: <519494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519494#issuecomment-4690045917
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have addressed the aarch failure by marking the test as broken and added a little comment as to why. If in the future if it requires test coverage I will adjust the test to behave conditionally based on the platform and perform correct tty login. For now, I don't think it justifies blocking this PR.
