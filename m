From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaq: init passthru.tests
Date: Wed, 27 Aug 2025 12:11:08 +0000
Message-ID: <427899.r3159519905@nixpkgs.nixlore.dev>
In-Reply-To: <427899@nixpkgs.nixlore.dev>
References: <427899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427899#pullrequestreview-3159519905
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setup seems a bit much for a package that does not rely on any options, i think we could simplify it by using directly a `runCommand` based passthru
