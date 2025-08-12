From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conman: init at 0.3.1
Date: Tue, 12 Aug 2025 16:07:12 +0000
Message-ID: <430136.c3180056053@nixpkgs.nixlore.dev>
In-Reply-To: <430136@nixpkgs.nixlore.dev>
References: <430136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430136#issuecomment-3180056053
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, forgot one thing: new modules have to be mentioned in release notes (25.11 for now). Squash that change to the `init module` commit (given it's last, `git commit --amend --no-edit` would fit the best), so that the docs are populated simultaneously with the module init.
