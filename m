From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] installShellFiles: Allow installManPage to take a piped input
Date: Fri, 22 Aug 2025 15:26:13 +0000
Message-ID: <428382.c3214772980@nixpkgs.nixlore.dev>
In-Reply-To: <428382@nixpkgs.nixlore.dev>
References: <428382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428382#issuecomment-3214772980
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, yeah the grep convinces me. Also it "clicked" that since no one wants to write Troff, and there are lots of powerful in-code CLI frameworks these days, programs that programmatically generate their own man pages are becoming more common.
