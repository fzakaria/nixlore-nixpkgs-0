From: "vorburger" <vorburger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gemini-cli: A system error occurred: uv_os_get_passwd returned ENOENT
Date: Thu, 11 Sep 2025 22:52:14 +0000
Message-ID: <442213.c3282874557@nixpkgs.nixlore.dev>
In-Reply-To: <442213@nixpkgs.nixlore.dev>
References: <442213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442213#issuecomment-3282874557
X-GitHub-Login: vorburger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually... apparently https://github.com/fabiospampinato/atomically/pull/16 would fix https://github.com/fabiospampinato/atomically/issues/13 which seems to be the root cause for https://github.com/google-gemini/gemini-cli/issues/6146.

Could the Nix package potentially use that patch? (I'm new to Nix.)
