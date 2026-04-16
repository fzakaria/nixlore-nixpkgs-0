From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: migrate to Go-based bridgev2 bridge
Date: Thu, 16 Apr 2026 18:54:27 +0000
Message-ID: <510662.c4262642429@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662#issuecomment-4262642429
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for keeping the Python bridge around: I am not sure if that is a good idea, since it is not maintained anymore since around september last year, and won't be maintained anymore if I'm correct.

Yes, it would never see any updates. But the migration is a non-trivial effort, I don't want to force the users to update NOW, or stuck on an outdated version of nixpkgs.
