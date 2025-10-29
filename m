From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 12:43:19 +0000
Message-ID: <456702.r3393050643@nixpkgs.nixlore.dev>
In-Reply-To: <456702@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#pullrequestreview-3393050643
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution. I have some feedback, but more importantly it doesn't appear to run:

```
thread 'main' panicked at /build/deadlock-modmanager-0.9.2-vendor/tauri-2.8.5/src/app.rs:1301:11:
Failed to setup app: error encountered during setup hook: Read-only file system (os error 30)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
