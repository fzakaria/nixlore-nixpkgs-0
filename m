From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Sun, 06 Dec 2026 09:11:25 +0000
Message-ID: <589626.c7454930174@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7454930174
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Switched `--prefix PATH` to `--suffix PATH` so system packages take precedence instead of being shadowed, while still providing a working out-of-the-box fallback.
