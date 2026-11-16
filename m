From: "arntanguy" <arntanguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergify-cli: init at 2026.10.11
Date: Mon, 16 Nov 2026 14:46:18 +0000
Message-ID: <581120.c6919695740@nixpkgs.nixlore.dev>
In-Reply-To: <581120@nixpkgs.nixlore.dev>
References: <581120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581120#issuecomment-6919695740
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s since you're also using mergify would you mind reviewing this too?

I mainly using to test configurations, for example:

```
$ nix run nixpkgs#mergify-cli --impure -- config validate
Fetching schema from https://docs.mergify.com…
Configuration file './.mergify.yml' is valid.
```

Or you can test a configuration against a PR `nix run nixpkgs#mergify-cli --impure -- config simulate https://github.com/mc-rtc/nixpkgs/pull/126`, and many more features that I have not used yet.
