From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Sun, 23 Nov 2025 06:56:34 +0000
Message-ID: <463358.c3567559767@nixpkgs.nixlore.dev>
In-Reply-To: <463358@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#issuecomment-3567559767
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested after [244a267](https://github.com/NixOS/nixpkgs/commit/244a267b70f276ecd198bf83b705f88b1875d35c)?

Commit [244a267](https://github.com/NixOS/nixpkgs/commit/244a267b70f276ecd198bf83b705f88b1875d35c) hasn't been tested individually, by itself, if that's what you mean; I hope I didn't misinterpret your question.

I only put the `parallel` implementation into a different commit for organization, because it's not directly related to implementing the `syncModels` option. Though I don't see why it wouldn't work if the HEAD commit works, since the implementation using `parallel` is the same in both commits.
