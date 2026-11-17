From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-signal: 26.10 -> 26.11, modernize; libsignal-ffi: 0.105.0 -> 0.106.1
Date: Tue, 17 Nov 2026 19:18:34 +0000
Message-ID: <589341.r5945006246@nixpkgs.nixlore.dev>
In-Reply-To: <589341@nixpkgs.nixlore.dev>
References: <589341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589341#pullrequestreview-5945006246
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thank you very much for your work!

This review is for all the mautrix package updates that you created:
#589332, #589333, #589341, #589342, #589344

---

You should split your commits, to make the history a bit cleaner:
1. (Signal only) Update libsignal-ffi
2. (Signal only) Add yourself as a maintainer to libsignal-ffi
3. Update the mautrix package
4. Add yourself as a maintainer to the mautrix package
5. Modernize the mautrix package

---

- The version updates themself look good to me
- finalattrs are preference, but I'm fine with it
- Your tag syntax doesn't really work, as it breaks with patches \
  which did occur (e.g. #566738) \
  we talked about it here: #452614
