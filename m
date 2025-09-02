From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-runner: SQLite3 required
Date: Tue, 02 Sep 2025 23:57:45 +0000
Message-ID: <439662.c3247178164@nixpkgs.nixlore.dev>
In-Reply-To: <439662@nixpkgs.nixlore.dev>
References: <439662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439662#issuecomment-3247178164
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i believe this is because sqlite3 isn't in the pubspec, but is instead intended to be installed via the system package manager (e.g. apt) as per the README requirements.
