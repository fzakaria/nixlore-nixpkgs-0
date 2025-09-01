From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Mon, 01 Sep 2025 20:31:02 +0000
Message-ID: <437137.c3243216302@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3243216302
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that was this sequence:

```
Sep 01 02:06:16 ofborg-core01 github-comment-filter[3326224]: 2025-09-01T02:06:16.408848Z  INFO ofborg::tasks::githubcommentfilter: Got job: IssueComment { action: Created, comment: Comment { body: "@ofborg eval", user: User { login: "Ross>
Sep 01 02:06:35 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:06:35.984334Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
Sep 01 02:08:46 ofborg-core01 evaluation-filter[3326223]: 2025-09-01T02:08:46.685410Z  INFO ofborg::tasks::evaluationfilter: Not interesting: NixOS/nixpkgs#437137 because of Unknown
```

I guess that ofborg just added the label again because the "internal ofborg error" happened with whatever it did when it responded to the comment.

There are no other logs about these internal errors, right?
