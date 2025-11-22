From: "briancarbone" <briancarbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tofu-ls: generate schemes in preBuild
Date: Sat, 22 Nov 2025 00:46:47 +0000
Message-ID: <463723.c3565154677@nixpkgs.nixlore.dev>
In-Reply-To: <463723@nixpkgs.nixlore.dev>
References: <463723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463723#issuecomment-3565154677
X-GitHub-Login: briancarbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to fix the issue I reported where completions fail to work in nested modules. In that issue thread, he seemed to think it was related to the schema not being available globally (due to the missing 'generate' command). I just tested and the schema is still not found.

Do completions work in nested modules for you?
