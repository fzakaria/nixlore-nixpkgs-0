From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 12:23:53 +0000
Message-ID: <518335.r4257720530@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#pullrequestreview-4257720530
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello there and welcome to `nixpkgs`. The PR looks overall good, but there are some small things that need tweaking. Not all things I'll suggest are required.

- The commit where you add yourself to the maintainer list should be the first and after that you can add yourself as a maintainer of the package directly.
- You may get rid of the soupeflous `with expressions;` and only add it where it's needed. We don't have bring the entire scope of a package-set into the package definition(s).
- Instead of using `sourceRoot = "source/..."` you may use `{src.name}/...`.
