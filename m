From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: remove refs to LLVM static libs that bloated closure
Date: Tue, 06 Oct 2026 04:23:44 +0000
Message-ID: <562660.c6009294351@nixpkgs.nixlore.dev>
In-Reply-To: <562660@nixpkgs.nixlore.dev>
References: <562660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562660#issuecomment-6009294351
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the links!

I've glanced over the issues/reverted PR and while a generic solution isn't in sight it looks like something for llvm might be possible if we can fiddle a bit with the cmake rules to install in separate directories (as that'll make llvm-config automagically work), with the additional load of checking nixpkgs for people pointing at .a directly from llvm.lib...
It doesn't look impossible but certainly not a 5 minutes fix, I'll let dragons lie a bit longer... :)
