From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stanza: Zip Slip Path Traversal in Model/Resource Extraction
Date: Thu, 17 Sep 2026 14:42:11 +0000
Message-ID: <564239.c5716271930@nixpkgs.nixlore.dev>
In-Reply-To: <564239@nixpkgs.nixlore.dev>
References: <564239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564239#issuecomment-5716271930
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stebalien fixed this in July by backporting the upstream security fixes with https://github.com/NixOS/nixpkgs/pull/543283. Thanks again!

stanza's version wasn't bumped for the release channel and stayed the same, which is why nixpkgs-security-tracker picks it up.

We're fine, I guess.
