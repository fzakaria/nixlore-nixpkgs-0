From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] inventree: drop
Date: Mon, 16 Mar 2026 09:31:58 +0000
Message-ID: <500291.c4066298987@nixpkgs.nixlore.dev>
In-Reply-To: <500291@nixpkgs.nixlore.dev>
References: <500291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500291#issuecomment-4066298987
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking the time to review and explain your concerns. I do appreciate the detailed feedback.

You're absolutely right that your points about the Python packaging aspects are valid. You're clearly more experienced in the Python + nixpkgs ecosystem than I am, and those improvements would definitely be valuable.

My main concern here is that the package was merged after being open for quite a while, receiving multiple reviews, and having the reported issues addressed. Ideally, the improvements you mentioned could have been incorporated in #499577 (which also bumps the Python version), instead of removing the package entirely.

Given the effort that @DavHau and @kurogeek already invested in getting this packaged, it would be great if there could have been an interative process rather than dropping it altogether. Especially since you took the time to point out a lot of issues that are now straightforward to fix.
