From: "amiryal" <amiryal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij-unwrapped: 0.45.1 -> 0.46.0
Date: Fri, 13 Nov 2026 15:47:15 +0000
Message-ID: <586859.c6857840530@nixpkgs.nixlore.dev>
In-Reply-To: <586859@nixpkgs.nixlore.dev>
References: <586859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586859#issuecomment-6857840530
X-GitHub-Login: amiryal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! I just heard about Zellij for the first time this week, around the new version announcement, and was eager to try it out.

```
$ nix run nixpkgs#zellij-unwrapped -- terminal
failed to create a windowing event loop

Caused by:
    os error at /build/zellij-unwrapped-0.46.0-vendor/source-registry-0/winit-0.30.13/src/platform_impl/linux/wayland/event_loop/mod.rs:89: The wayland library could not be loaded
```

Are there already plans to support the new built-in terminal? Where would this discussion preferably happen?
