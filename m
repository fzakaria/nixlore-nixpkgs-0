From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix timing issues
Date: Fri, 06 Nov 2026 13:29:53 +0000
Message-ID: <583850.c6685979867@nixpkgs.nixlore.dev>
In-Reply-To: <583850@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850#issuecomment-6685979867
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built atuin (on your previous force-push which is 174657db20d77d12801a93459daa9da14b7254d6) on x86_64-linux and aarch64-linux, both passed.
Overall this solution looks cleaner than hunting down individual tests (or test suites), hopefully 30s is enough for each one.
