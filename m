From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: disable installCheck on aarch64-linux when cudaSupport is enabled
Date: Wed, 28 Jan 2026 14:17:54 +0000
Message-ID: <484719.c3811573581@nixpkgs.nixlore.dev>
In-Reply-To: <484719@nixpkgs.nixlore.dev>
References: <484719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484719#issuecomment-3811573581
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should disable this, I recently experienced the same issue, which was a real one, and had to alter the LD_LIBRARY_PATH to fix the issue.
