From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp, whisper-cpp: bundled GGML libraries collide in buildEnv
Date: Wed, 26 Aug 2026 12:50:04 +0000
Message-ID: <554440.c5425550032@nixpkgs.nixlore.dev>
In-Reply-To: <554440@nixpkgs.nixlore.dev>
References: <554440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554440#issuecomment-5425550032
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you need both in this env? Not a fix but perhaps you could side step the issue by having them both on separate envs? The web APIs are exposed on the host anyway so it shouldn't be an issue.
