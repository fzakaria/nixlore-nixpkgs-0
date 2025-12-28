From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_cli: init at 0.1.0-alpha.2
Date: Sun, 28 Dec 2025 15:58:21 +0000
Message-ID: <474806.c3694847823@nixpkgs.nixlore.dev>
In-Reply-To: <474806@nixpkgs.nixlore.dev>
References: <474806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474806#issuecomment-3694847823
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bevy lint is another tricky member here:

```bash
$ bevy lint
error: bevy_lint is not present, install bevy_lint via `bevy lint install`

$ bevy lint install
error: error decoding response body

$ bevy lint install --verbose
error: error decoding response body

Caused by:
    invalid type: map, expected a sequence at line 1 column 0
```

---

According to [docs](https://thebevyflock.github.io/bevy_cli/linter/install.html#manual-with-rustup) it requires nightly so I would skip it for now (users can add them locally if needed).
