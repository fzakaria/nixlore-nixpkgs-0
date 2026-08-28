From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn-berry: 4.14.1 -> 4.18.0
Date: Fri, 28 Aug 2026 08:53:37 +0000
Message-ID: <555729.c5450482470@nixpkgs.nixlore.dev>
In-Reply-To: <555729@nixpkgs.nixlore.dev>
References: <555729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555729#issuecomment-5450482470
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I independently built `proton-authenticator` from the PR head on `x86_64-linux`:

```console
nix build github:NixOS/nixpkgs/d6b70ff65c3f2f51606bec61e0e6cbd62562ba49#proton-authenticator
```

The Yarn installation, Webpack/Tauri build, and Rust tests all completed successfully (1 passed, 0 failed). I also launched the resulting application successfully.

The changes for proton-authenticator look good to me.

I also tested the functionality of the app.
