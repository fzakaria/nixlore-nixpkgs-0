From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.typegist: init at 0.0.0
Date: Wed, 09 Sep 2026 13:12:09 +0000
Message-ID: <559346.c5602415992@nixpkgs.nixlore.dev>
In-Reply-To: <559346@nixpkgs.nixlore.dev>
References: <559346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559346#issuecomment-5602415992
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should close this PR in favor of this one https://github.com/NixOS/nixpkgs/pull/559361

I don’t really care either way & it is a fully independent but also optional dependency from the other—it’s just that it whether it exists or not needs to be handled. I opened both so the independent one _could_ be merged first where its cherry-picked commit would be dropped out on rebasing—or the other is merged removing the need for this. I’ve been trying to break up commits to get reviews faster since larger PRs are slower (& this platform doesn’t support a stacked patches workflow like Gerrit & others).
