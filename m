From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rusty-v8: generalize and adopt it for all packages requiring rusty-v8 where feasible
Date: Tue, 07 Jul 2026 09:27:31 +0000
Message-ID: <533935.c4902263327@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935#issuecomment-4902263327
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I adapted the code to provide one named package for each major rusty-v8 version. When testing codex and codex-acp with 146.9.0 instead of 146.4.0, this worked just fine. Then I also adapted the update scripts to create new major versions when required, and tested it with codex-acp, as the latest upstream requires rusty-v8 147.
These code changes are currently "on top" of the previous commits. I can later see how to squash them if accepted.

This limits the number of rusty-v8 versions to the reasonable minimum. Minimizing it further is unreasonable in my opinion.
Edit: Yes, old/unused rusty-v8 versions have to be manually removed for now.
