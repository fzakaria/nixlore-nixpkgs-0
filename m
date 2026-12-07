From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apache BuildStream: path traversal via unvalidated CAS Directory
Date: Mon, 07 Dec 2026 23:54:33 +0000
Message-ID: <594158.c7500018827@nixpkgs.nixlore.dev>
In-Reply-To: <594158@nixpkgs.nixlore.dev>
References: <594158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594158#issuecomment-7500018827
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BuildStream has been updated to 2.8.2, which fixes this CVE,, within Nixpkgs master branch: https://github.com/NixOS/nixpkgs/pull/595833.

It was subsequently backported in:

- [x] https://github.com/NixOS/nixpkgs/pull/596882
- [x] https://github.com/NixOS/nixpkgs/pull/596883

Given these actions, I consider the security report resolved, in good faith.

Thank you for bringing this to my attention.
