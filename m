From: "Knuspii" <Knuspii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgccli: init at 0.61.2
Date: Mon, 23 Mar 2026 04:46:11 +0000
Message-ID: <500774.r3989273721@nixpkgs.nixlore.dev>
In-Reply-To: <500774@nixpkgs.nixlore.dev>
References: <500774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500774#pullrequestreview-3989273721
X-GitHub-Login: Knuspii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

PR title does not follow nixpkgs conventions.

Please use the format:
`<pkgname>: <action> <version>`

e.g.:
mgccli: init at 0.53.0

---

platforms can be simplified to:
`platforms = lib.platforms.all;` or `platforms = lib.platforms.unix;`

**Or you can also just remove it.**
