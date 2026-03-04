From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mdbook-linkcheck2: init at 0.12.0
Date: Wed, 04 Mar 2026 09:23:48 +0000
Message-ID: <491741.c3996285936@nixpkgs.nixlore.dev>
In-Reply-To: <491741@nixpkgs.nixlore.dev>
References: <491741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491741#issuecomment-3996285936
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also must replace all usages of mdbook-linkcheck or otherwise eval fails.

Exactly 

I'd honestly prefer not dropping mdbook-linkcheck in this PR as I think it'll block getting the alternative merged, which will allow users to fix their builds. Replacing mdbook-linkcheck in the codebase seems like its own effort

@phaer would that work for you?
