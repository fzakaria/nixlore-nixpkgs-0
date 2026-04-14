From: "anadon" <anadon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkosi: "mkosi vm" fails because mkosi-sandbox wrapper breaks sandbox.main() __name__ guard
Date: Tue, 14 Apr 2026 19:40:57 +0000
Message-ID: <510068.c4246649368@nixpkgs.nixlore.dev>
In-Reply-To: <510068@nixpkgs.nixlore.dev>
References: <510068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510068#issuecomment-4246649368
X-GitHub-Login: anadon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a part of a series of bug reports related to a tool I'm building, [depauditd](https://gitlab.com/anadon/depauditd).  Reports will be cross-linked after all submissions, and have [related files here](https://gitlab.com/anadon/depauditd/-/tree/main/docs/upstream-reports?ref_type=heads) at commit `b27c12551a915616ac6e2c4a17bd2c8f75e37d6d3d6417bb4f065869fac35811`.  Reports are LLM generated and have been reviewed by me before submis

## Prior work

Yes, I have searched the existing issues — no match.  Related precedent of the same wrapper class: [NixOS/nixpkgs#397962](https://github.com/NixOS/nixpkgs/issues/397962) (ukify).
