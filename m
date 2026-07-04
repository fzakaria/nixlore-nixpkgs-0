From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stremio-linux-shell: 1.0.2 -> 1.1.2; install more files
Date: Sat, 04 Jul 2026 16:59:50 +0000
Message-ID: <538322.c4883145734@nixpkgs.nixlore.dev>
In-Reply-To: <538322@nixpkgs.nixlore.dev>
References: <538322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538322#issuecomment-4883145734
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stremio-linux-shell officially has a flag for disabling the window decor, that's why i asked. no problem though :)

Oh, right, I completely forgot about that. So you're thinking of adding this flag to the wrapper? I don't know. Imo the cleaner solution would definitely be to ask upstream to turn it into a setting, just like `kde-theme`. If that doesn't work, I guess we could add an input that allows adding the flag to the wrapper.
