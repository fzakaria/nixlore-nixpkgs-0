From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.1.0 -> 2.2.0
Date: Sun, 18 Jan 2026 19:01:21 +0000
Message-ID: <480406.c3765611879@nixpkgs.nixlore.dev>
In-Reply-To: <480406@nixpkgs.nixlore.dev>
References: <480406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480406#issuecomment-3765611879
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird could you add backport to 25.11 labels please?

No, 25.11 has pocket-id v1, and v2 contains [breaking changes](https://github.com/NixOS/nixpkgs/pull/477919) which [shouldn't be backported](https://github.com/NixOS/nixpkgs/blob/61f3737eec3ca9c7722e1be66fa6f212336b6aab/CONTRIBUTING.md#changes-acceptable-for-releases).

What do you need exactly? If a release contains fixes to critical bugs or security issues, we can try to backport that, but new features after a breaking change won't be backported.

If you want, you can include an unstable package on your 25.11 system, you can search the internet for guides. If you're having trouble with it, I'm happy to help.
