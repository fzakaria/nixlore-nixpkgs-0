From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.224.11 -> 0.225.9
Date: Thu, 26 Feb 2026 07:01:15 +0000
Message-ID: <494156.c3964533407@nixpkgs.nixlore.dev>
In-Reply-To: <494156@nixpkgs.nixlore.dev>
References: <494156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494156#issuecomment-3964533407
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that could be related to the new wgpu based rendering backend? I'd have to take a closer look at the specifics of that PR first though.

Edit: it looks like this test failure may be related to https://github.com/zed-industries/zed/pull/48800 but still unclear why

```
zed-editor>     thread 'zed::tests::test_window_edit_state_restoring_enabled' (38825) panicked at crates/zed/src/zed.rs:2852:9:
zed-editor>     assertion failed: window_is_edited(window, cx)
```
