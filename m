From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bagels: 0.3.9 -> 0.3.12
Date: Wed, 04 Mar 2026 09:47:36 +0000
Message-ID: <493154.c3996408631@nixpkgs.nixlore.dev>
In-Reply-To: <493154@nixpkgs.nixlore.dev>
References: <493154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493154#issuecomment-3996408631
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tiferrei 
```
Exception: Failed to sync database schema: (sqlite3.OperationalError) unable to open database file
(Background on this error at: https://sqlalche.me/e/20/e3q8)
```

So the fun part is that [i was involved in merging the pr adding bagels to nixpkgs](https://github.com/NixOS/nixpkgs/pull/404102), which was on version `0.3.8`, and i believe the database i created during my testing is no longer compatible with `0.3.12` :smile:

I dont think that there is much we can do about this though :)
`rm ~/.local/share/bagels/db.db` fixed my issue
