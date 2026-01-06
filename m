From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud32: notify_push broken with sqlite
Date: Tue, 06 Jan 2026 11:38:30 +0000
Message-ID: <476262.c3714384368@nixpkgs.nixlore.dev>
In-Reply-To: <476262@nixpkgs.nixlore.dev>
References: <476262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476262#issuecomment-3714384368
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd expect it to be reproducible though with the sqlite test, no?

> This is only recommended by upstream for local development, so you should probably switch to either postgres or mariadb.

I mean, given "you shouldn't use that" and you not being able to reasonably test this, it'd be fair IMHO to just don't support the sqlite case with notify_push.
