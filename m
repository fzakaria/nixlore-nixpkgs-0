From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elephant: init at 2.1.1
Date: Sat, 11 Oct 2025 12:26:12 +0000
Message-ID: <450973.c3393259163@nixpkgs.nixlore.dev>
In-Reply-To: <450973@nixpkgs.nixlore.dev>
References: <450973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450973#issuecomment-3393259163
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just built and see that there are no providers, which is apparently required for this to work - in addition a service is now a hard requirement for this to run at all

a revert is in order here, unfortunately
