From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.11] python3Packages.gradio: mark insecure
Date: Tue, 09 Jun 2026 09:55:35 +0000
Message-ID: <500876.c4658590307@nixpkgs.nixlore.dev>
In-Reply-To: <500876@nixpkgs.nixlore.dev>
References: <500876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500876#issuecomment-4658590307
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not backport patches from [gradio-app/gradio@`gradio@6.6.0` (release)](https://github.com/gradio-app/gradio/releases/tag/gradio@6.6.0)?

I tried `fetchpatch`'ing the relevant commits, but they don't apply. Gradio is a rapidly moving target.

_(apologies or the late response, i forgot to post here after testing)_
