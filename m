From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: 0.4.3 -> 0.4.6
Date: Tue, 30 Dec 2025 23:29:27 +0000
Message-ID: <472587.r3619729116@nixpkgs.nixlore.dev>
In-Reply-To: <472587@nixpkgs.nixlore.dev>
References: <472587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472587#pullrequestreview-3619729116
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TUI is unresponsive, and it does not seems to be able to open a single db file:
```
$ lazysql sqlite:///app.db
2025/12/31 00:28:11 could not connect to database sqlite:///app.db: unable to open database file: out of memory (14)
```
