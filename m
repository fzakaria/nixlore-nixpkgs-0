From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 18:58:33 +0000
Message-ID: <494349.c4007036874@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4007036874
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The focus is on review, rather than on merge. With security-sensitive package PRs, having timely merge with appropriate review is critical. 

I think there is an important distinction: all changes create risks, many changes fix _some_ defects, relatively few changes are urgent fixes to critical problems. 

I expect that sometimes, but not too often, a security review will end with the conclusion «this is a fix that we need merged yesterday» and the corresponding action. But it is good that it is treated as an emergency exception, the default being to review for security concerns, but to give other maintainers a chance to think about maintainability implications / breaking changes, if it is not urgent.
