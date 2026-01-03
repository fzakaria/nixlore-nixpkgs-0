From: "MonaMayrhofer" <MonaMayrhofer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sat, 03 Jan 2026 14:14:02 +0000
Message-ID: <428369.c3707081693@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3707081693
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I have already sunk a lot more time into this PR than I ever intended, and I expect that the fabulous #476455 will solve the problem that this PR tries to address in a more general manner, I am inclined to not address @SuperSandro2000's very welcome review about devendoring the dependencies, nor to try and incorporate the fixes for darwin in https://github.com/alycda/nixpkgs/commit/e4abc7be81d408123ccafd970964d76e05113092 into this PR.

I believe if we really want to update tracy *quick* then this PR is in a mergeable state (if wanted i can rebase it and don't expect any major breakage), but given that it has already been going on since July i think that the better way would be to just wait a little while longer for #476455 and simply discontinue and close this PR.

@nagisa what are your thoughts on this?
