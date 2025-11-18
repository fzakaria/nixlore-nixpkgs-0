From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{gradio: 5.49.1 -> 6.1.0,gradio-client: 1.12.1 -> 2.0.1,gradio-pdf: 0.0.22 -> 0.0.23}
Date: Tue, 18 Nov 2025 08:50:17 +0000
Message-ID: <446537.c3546253266@nixpkgs.nixlore.dev>
In-Reply-To: <446537@nixpkgs.nixlore.dev>
References: <446537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446537#issuecomment-3546253266
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now https://github.com/gradio-app/gradio/releases/tag/%40gradio%2Fclient%401.19.1 and https://github.com/gradio-app/gradio/releases/tag/gradio%405.49.1.

You now also need to add `pillow` to `pythonRelaxDeps`.
