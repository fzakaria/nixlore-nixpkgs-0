From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-duo: init at 8.57.1
Date: Mon, 12 Jan 2026 15:41:59 +0000
Message-ID: <468179.c3739204498@nixpkgs.nixlore.dev>
In-Reply-To: <468179@nixpkgs.nixlore.dev>
References: <468179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468179#issuecomment-3739204498
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About point 1, the source is a mono repo that builds a lot of stuff.

In particular, I'm only building Duo CLI. Sources are in https://gitlab.com/gitlab-org/editor-extensions/gitlab-lsp/-/tree/main/packages/cli?ref_type=heads and you can see in that readme (or just test by yourself) that the binary built by that package is `duo`. In the npm registry you can see the same: https://www.npmjs.com/package/@gitlab/duo-cli

I'm not against maybe in the future building several packages (like gitlab lsp) from the same package as different outputs, but for now this is the only package I really wanted to use. That can be refactored later if needed.

About point 2, it's fair, but it's also true that I included an auto update script that should perform that update once merged. I'd love it if you could merge now and then that would make me see if that script works fine. But in any case I understand your point and I'll update it ASAP if it's not yet merged. Today I can't, sorry.

Thanks for the review!
