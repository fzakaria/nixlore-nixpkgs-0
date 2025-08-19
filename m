From: "AsbjornOlling" <AsbjornOlling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: fix builds with vulkanSupport
Date: Tue, 19 Aug 2025 13:47:59 +0000
Message-ID: <434368.c3200846055@nixpkgs.nixlore.dev>
In-Reply-To: <434368@nixpkgs.nixlore.dev>
References: <434368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434368#issuecomment-3200846055
X-GitHub-Login: AsbjornOlling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This *might* actually be an issue with incorrect dependencies of nixpkgs' shaderc. I'm currently investigating...

Also, I just opened a PR that removes the bfloat16 patch from llama-cpp package, so you (hopefully?) won't be able to rely on that patch file in the near future.
