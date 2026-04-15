From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: 1.11.0 -> 1.15.0
Date: Wed, 15 Apr 2026 22:11:33 +0000
Message-ID: <510296.c4255956308@nixpkgs.nixlore.dev>
In-Reply-To: <510296@nixpkgs.nixlore.dev>
References: <510296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510296#issuecomment-4255956308
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm...I'm clueless about the hash mismatch on darwin. I guess it's fine if we drop it for now then. Might be good to add `broken = stdenv.hostPlatform.isDarwin;`, otherwise users might get confused why it suddenly doesn't work on darwin anymore.

Yes, it caught me by surprise, I'm sorry this pull request is a busy cluttered with the force pushes. Thanks, I have added this.
