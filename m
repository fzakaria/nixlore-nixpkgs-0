From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llama-cpp.service: add support for --models-dir flag
Date: Wed, 04 Feb 2026 22:12:02 +0000
Message-ID: <477593.c3850006934@nixpkgs.nixlore.dev>
In-Reply-To: <477593@nixpkgs.nixlore.dev>
References: <477593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477593#issuecomment-3850006934
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to merge this, as this basically makes both the `model` and `modelsDir` optional. So `--model-presets` can be used via `extraFlag`
