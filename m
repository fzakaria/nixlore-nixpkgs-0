From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Update yarn-berry to 4.14
Date: Sun, 26 Apr 2026 16:08:16 +0000
Message-ID: <513716.c4322440393@nixpkgs.nixlore.dev>
In-Reply-To: <513716@nixpkgs.nixlore.dev>
References: <513716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513716#issuecomment-4322440393
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can simply provide that specific pinned version to all dependents and then we will be able to safely update Yarn to 4.14.

I disagree with this being a good idea. No other package manager that we use in nixpkgs(to the best of my knowledge) needs this outside of major versions. I would rather test if we can just regenerate yarn dependency hashes or otherwise resolve this, but pinning the yarn version of every package that depends on it is an anti-pattern I would like to avoid, as it's also yet another thing that can break when packages are updated.
