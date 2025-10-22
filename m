From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Wed, 22 Oct 2025 20:35:59 +0000
Message-ID: <452963.c3434126014@nixpkgs.nixlore.dev>
In-Reply-To: <452963@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#issuecomment-3434126014
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question, @rafaelrc7, as I can't reproduce the problem either with the method above. Can you please delete/move your `config.json`? I think you have an invalid path in there, and this is causing this weird behaviour. Please let the software generate a fresh config.json, or make sure your paths in the config file are starting with `@prefix@`.
