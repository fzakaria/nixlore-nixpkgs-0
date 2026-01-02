From: "HungryJoe" <HungryJoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: 0.4.3 -> 0.4.6
Date: Fri, 02 Jan 2026 18:40:12 +0000
Message-ID: <472587.c3706007176@nixpkgs.nixlore.dev>
In-Reply-To: <472587@nixpkgs.nixlore.dev>
References: <472587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472587#issuecomment-3706007176
X-GitHub-Login: HungryJoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TUI is unresponsive, and it does not seems to be able to open a single db file:
> 
> ```
> $ lazysql sqlite:///app.db
> 2025/12/31 00:28:11 could not connect to database sqlite:///app.db: unable to open database file: out of memory (14)
> ```

I built from source, and was able to connect to both a PostgreSQL and a SQLite database, and browse tables and their records in both.

### Build command
```bash
nix build github:r-ryantm/nixpkgs/f704397ccde175b6775019d3ebd24d937272cbd7#lazysql
```

### Environment
* `uname -mrs`: `Darwin 24.6.0 x86_64`
* `nix --version`: `nix (Nix) 2.31.2`

Let me know if there's other context that would be helpful.
