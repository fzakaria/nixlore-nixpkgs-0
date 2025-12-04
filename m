From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The restic backup module should better scope the `forget` command
Date: Thu, 04 Dec 2025 17:00:45 +0000
Message-ID: <465973.c3613257734@nixpkgs.nixlore.dev>
In-Reply-To: <465973@nixpkgs.nixlore.dev>
References: <465973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465973#issuecomment-3613257734
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to make sense here, I don't see why this shouldn't work. In your case, the `--host` option wouldn't matter as these are two backups on the same host anyway, right?
