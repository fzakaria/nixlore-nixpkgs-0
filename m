From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wassima: use cacert bundle instead of vendored CA list
Date: Sun, 25 Oct 2026 16:52:45 +0000
Message-ID: <578891.r5644211599@nixpkgs.nixlore.dev>
In-Reply-To: <578891@nixpkgs.nixlore.dev>
References: <578891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578891#pullrequestreview-5644211599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This project allows you to access your original operating system trust store, thus helping you to verify the remote peer certificates. It automatically fallback to an embedded trust store generated from the CCADB trusted source.

So what's the point of embedding cacert in the first place?
