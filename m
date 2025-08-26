From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dropping Flutter 3.24
Date: Tue, 26 Aug 2025 03:49:20 +0000
Message-ID: <436998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436998
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's starting to get tricky to maintain old Flutter versions again, especially with all the recent changes to Pub and asset handling.

3.24 is a year old now (4 releases behind). I'd like to drop it.

There are still several packages that use 3.24. Maintainers, are you able to update these?

We can drop or update unmaintained packages with 3.24 I guess. I'm leaning more towards dropping due to the large number. It looks like most were introduced and abandoned by the same one or two people.

- `ente-auth` @niklaskorz @schnow265 @zi3m5f @gepbird
- `expidus.calculator` @RossComputerGuy
- `expidus.file-manager` @RossComputerGuy
- ~`bloomeetunes` (unmaintained)~ 
- ~`flut-renamer` (unmaintained)~
- ~`gopeed` (unmaintained)~
- ~`harmony-music` (unmaintained)~
- ~`localsend` @sikmir @linsui @Pandapip1~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436998
