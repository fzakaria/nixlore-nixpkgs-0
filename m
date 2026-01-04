From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: fix cross build for windows platforms
Date: Sun, 04 Jan 2026 18:48:19 +0000
Message-ID: <476283.c3708328227@nixpkgs.nixlore.dev>
In-Reply-To: <476283@nixpkgs.nixlore.dev>
References: <476283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476283#issuecomment-3708328227
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `FILE_COMPILE` can't be set outside of cross without breaking those builds, so I put that condition back in and made the `nativeBuildInputs` one the same.
