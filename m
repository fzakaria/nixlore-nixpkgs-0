From: "Yukkku" <Yukkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbowarp-desktop: init at 1.17.1
Date: Sun, 22 Nov 2026 08:06:12 +0000
Message-ID: <591616.c7076310107@nixpkgs.nixlore.dev>
In-Reply-To: <591616@nixpkgs.nixlore.dev>
References: <591616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591616#issuecomment-7076310107
X-GitHub-Login: Yukkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed the review feedback from #590741:

- Replaced the patches with `substituteInPlace`.
- Added darwin support (`aarch64-darwin` / `x86_64-darwin`).

nixpkgs-review passes on all platforms (see the report above).

However, I don't have a Mac, so I haven't been able to check that the app actually runs on macOS. The darwin builds have only been checked on CI. If someone with a Mac could give it a quick try, I'd really appreciate it.

(translated by Claude Opus 5.5 from Japanese. Here is the prompt )
> 以下の内容でコメントを残しておきたいので, 英語でまとめてください
>
> - 前のPRで指摘された点は修正してあること
> - 手元にMacが無いためMacでの動作確認はできていないこと
