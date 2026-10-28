From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lycheeslicer: 7.6.6 -> 8.0.3
Date: Wed, 28 Oct 2026 07:30:08 +0000
Message-ID: <571796.r5679199725@nixpkgs.nixlore.dev>
In-Reply-To: <571796@nixpkgs.nixlore.dev>
References: <571796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571796#pullrequestreview-5679199725
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR also doesn't fulfill our contribution guidelines, especially the AI policy part of it. The PR description has a template and users are expected to follow it and not just replace it with whatever LLM spits out. @hishpeck Please read the contribution guidelines and follow them: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

This also includes

> Contributors are expected to be able to answer questions about their contribution and respond to feedback appropriately, without simply forwarding messages back and forth to automated tools.

In my opinion, it's always easier to just write comments and PR description with how you understand the change in your words, even if english may not be your first language. This also shows respect for other peoples time.

---

I also think the C shim was unmaintainable. The machine-id tmpfs is a strange hack, I'd appreciate if you talk to upstream and ask to also support reading from /etc/machine-id. You could refer to https://wiki.debian.org/MachineId for example.
