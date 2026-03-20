From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: Use dlopen ELF notes
Date: Fri, 20 Mar 2026 21:22:49 +0000
Message-ID: <500935.c4101026209@nixpkgs.nixlore.dev>
In-Reply-To: <500935@nixpkgs.nixlore.dev>
References: <500935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500935#issuecomment-4101026209
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One disadvantage I can think of is this can potentially break renderdoc with vulkan rendering because it doesn't respect the runpath <https://github.com/baldurk/renderdoc/issues/3403>. I don't think that's necessarily blocking, just something to keep in mind.
