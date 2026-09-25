From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vlc: init module
Date: Fri, 25 Sep 2026 16:48:50 +0000
Message-ID: <554009.rc4106700704@nixpkgs.nixlore.dev>
In-Reply-To: <554009.rc4106619129@nixpkgs.nixlore.dev>
References: <554009@nixpkgs.nixlore.dev> <554009.rc4106619129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554009#discussion_r4106700704
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -76,6 +76,8 @@
>  
>  - [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
>  
> +- [VLC media player](https://www.videolan.org/), a free and open source cross-platform multimedia player. Available as programs.vlc.

Thank you! So that's why it was failing the CI! I should have verified it by rebuilding with my own nixpkgs instead of just copy-pasting the module...
