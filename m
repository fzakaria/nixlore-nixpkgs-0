From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Update yarn-berry to 4.14
Date: Sun, 26 Apr 2026 17:36:42 +0000
Message-ID: <513716.c4322605957@nixpkgs.nixlore.dev>
In-Reply-To: <513716@nixpkgs.nixlore.dev>
References: <513716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513716#issuecomment-4322605957
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would rather test if we can just regenerate yarn dependency hashes or otherwise resolve this

Ok, patching `.yarnrc.yml`, `yarn.lock` and regenerating the `hash` for `fetchYarnBerryDeps` seems to have done the trick: https://github.com/NixOS/nixpkgs/pull/513745/changes#diff-54a314f229649df4b08871df9d1014c0587c725b3c9d2541519708503071914e

Now I just need to rinse and repeat for all dependents:
