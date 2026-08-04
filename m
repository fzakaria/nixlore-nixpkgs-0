From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mkhl.shfmt: do not set default `shfmt` path
Date: Tue, 04 Aug 2026 09:23:41 +0000
Message-ID: <549057.c5177081901@nixpkgs.nixlore.dev>
In-Reply-To: <549057@nixpkgs.nixlore.dev>
References: <549057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549057#issuecomment-5177081901
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, but not all the extension behave as such, if I remember correctly.

It would be really great to, instead of breaking user environments (what this PR is going to do), provide some kind of functions (in passthru) that would not setup the default config.

E.g.:

```
extensions = [
  prettier.prettier.withoutDefaults # this would not install the default value
  foo.bar # This would install the default value
];
```

Please excuse my brevity, doing this from a smartphone in a bumpy bus is some kind of challenge.
