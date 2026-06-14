From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix elixir otp version
Date: Sun, 14 Jun 2026 13:11:16 +0000
Message-ID: <531598.c4701850596@nixpkgs.nixlore.dev>
In-Reply-To: <531598@nixpkgs.nixlore.dev>
References: <531598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531598#issuecomment-4701850596
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grepping the code, I couldn't find any package that depends on `elixir` top-level attribute. All packages get elixir through `beamPackages`. I didn't check `elixir-ls`, `ex_doc`, and `lfe`, but I'm guessing it's the same.
