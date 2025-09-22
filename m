From: "felissedano" <felissedano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Mon, 22 Sep 2025 00:54:25 +0000
Message-ID: <445085.c3316422791@nixpkgs.nixlore.dev>
In-Reply-To: <445085@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#issuecomment-3316422791
X-GitHub-Login: felissedano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews!

I have made the changes and (force) pushed it.

> I saw you had `gtk3` in a previous commit, does this require a GTK3 wrapper? Or does run fine without one?

I think it is probably not needed. Saw it was one of the inputs for another javafx app I saw in the nixpkgs hence I added it, but I was able to build it without `gtk3`. So I have removed it for the new commit.

Let me know if it is all good now.
