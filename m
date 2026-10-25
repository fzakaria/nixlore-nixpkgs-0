From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sphinxHook
Date: Sun, 25 Oct 2026 13:56:51 +0000
Message-ID: <578768.c6398538598@nixpkgs.nixlore.dev>
In-Reply-To: <578768@nixpkgs.nixlore.dev>
References: <578768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578768#issuecomment-6398538598
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in #573479, will make it's way to master through the next staging-next cycle. short-term workaround is to collapse multi-item lists into one: `[ "html" "man" ]` into `[ "html man" ]`, and such
