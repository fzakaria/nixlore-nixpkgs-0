From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-edge: no active committer in meta.maintainers
Date: Mon, 01 Sep 2025 17:00:20 +0000
Message-ID: <439236.c3242933835@nixpkgs.nixlore.dev>
In-Reply-To: <439236@nixpkgs.nixlore.dev>
References: <439236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439236#issuecomment-3242933835
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
-  * Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one active committer among the maintainers.
+  * Any security-critical fast-moving package such as Chrome or Firefox (or their forks) must have at least one actively contributing committer among the maintainers.
```

I could go further and mention
- reviewing
- merging
- backporting

Yes, we left active open for interpretation, but with only a handful of PRs in 2025 I wouldn't consider the committer in question active.
