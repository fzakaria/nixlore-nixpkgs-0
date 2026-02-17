From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Tue, 17 Feb 2026 07:41:16 +0000
Message-ID: <478539.rc2815434749@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2813977483@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2813977483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2815434749
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md

A better message could be a warning that says:
```
Warning!!!!!! The package <package> <problem> and may lead into these problems like: <list>, We strongly recommend <recommendation>. 

Please note: This issues listed above may not be covered in an issue.
```
So with a package being like nim1 and problem being it doesn't exist, recommend nim2 & problems may include security vulnerabilities, package building issue.
Would look like:
```
Warning!!!!!! The package nim1, doesn't exist and may lead into these problems like: security vulnerabilities & package building issues , We strongly recommend using nim or nim-unwrapped (v2). 

Please note: This issues listed above may not be covered in an issue/will be automatically closed.
```
Because I find the message that you mentioned @infinisil having a lot of idioms personally.
