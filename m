From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: aichat
Date: Wed, 19 Nov 2025 23:53:18 +0000
Message-ID: <451462.c3555114437@nixpkgs.nixlore.dev>
In-Reply-To: <451462@nixpkgs.nixlore.dev>
References: <451462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451462#issuecomment-3555114437
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is occuring because the `stop-words` crate has non-deterministic hashing order in one of its dictionaries.
