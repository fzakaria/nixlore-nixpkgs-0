From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] matrix-authentication-service: 1.0.0 -> 1.1.0
Date: Fri, 29 Aug 2025 13:41:04 +0000
Message-ID: <438225.c3237087568@nixpkgs.nixlore.dev>
In-Reply-To: <438225@nixpkgs.nixlore.dev>
References: <438225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438225#issuecomment-3237087568
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build with rustc 1.86.0
```
   Compiling oauth2-types v1.1.0 (/build/source/crates/oauth2-types)
   Compiling sentry-core v0.42.0
error[E0658]: `let` expressions in this position are unstable
   --> crates/oauth2-types/src/oidc.rs:683:12
    |
683 |         if let Some(scopes) = &metadata.scopes_supported
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information
   Compiling wasmprinter v0.235.0
   Compiling hyper v1.6.0
   Compiling mas-keystore v1.1.0 (/build/source/crates/keystore)
   Compiling sentry-backtrace v0.42.0
For more information about this error, try `rustc --explain E0658`.
error: could not compile `oauth2-types` (lib) due to 1 previous error
```
