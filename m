From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cook-cli: re-add server
Date: Sun, 16 Aug 2026 21:41:26 +0000
Message-ID: <552347.c5309814362@nixpkgs.nixlore.dev>
In-Reply-To: <552347@nixpkgs.nixlore.dev>
References: <552347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552347#issuecomment-5309814362
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, i removed the last commit

Also, i changed from `lib.optionals withSync [ "sync" ]` to `lib.optional withSync "sync"`

---

In another PR, would you accept the change if it was applied to `longDescription` ?
