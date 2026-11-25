From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] far2l: Enable precise plugins selection
Date: Wed, 25 Nov 2026 08:14:03 +0000
Message-ID: <576158.r6053966294@nixpkgs.nixlore.dev>
In-Reply-To: <576158@nixpkgs.nixlore.dev>
References: <576158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576158#pullrequestreview-6053966294
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- Add `jumpword` and `transformer` to plugin selection: upstream enables both by default, so `plugins = [ ]` still builds them and neither can be selected explicitly.
- Add `imagemagick` and `ffmpeg` to `runtimeDeps` when `imageviewer` is enabled: it executes `convert`, `ffmpeg` and `ffprobe`, but neither dependency reaches the wrapper's PATH.
