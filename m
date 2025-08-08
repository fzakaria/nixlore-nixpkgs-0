From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sesh: 2.16.0 -> 2.17.1, add randomdude to maintainers list
Date: Fri, 08 Aug 2025 06:49:07 +0000
Message-ID: <430134.c3166764281@nixpkgs.nixlore.dev>
In-Reply-To: <430134@nixpkgs.nixlore.dev>
References: <430134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430134#issuecomment-3166764281
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to close:
```sh
# 2, because you have 2 commits currently
# and mixed reset (default value) to keep your changes intact
git reset HEAD~2

git commit maintainers -m "maintainers: add randomdude"

# here you interactively choose the maintainers line (git will provide the instructions)
git commit -p pkgs -m "sesh: add randomdude to maintainers"

# and commit the rest, which is version bump + new hashes
git commit pkgs -m "sesh: 2.16.0 -> 2.17.1"

# and finally you force-push the branch here
git push --force-with-lease
```
