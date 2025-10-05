From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: fails to build projects based on `esp-idf` framework due to platformio
Date: Sun, 05 Oct 2025 02:00:26 +0000
Message-ID: <442676.c3368671166@nixpkgs.nixlore.dev>
In-Reply-To: <442676@nixpkgs.nixlore.dev>
References: <442676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442676#issuecomment-3368671166
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What works for me is setting up a FHS shell with `buildFHSEnv`, setting up a venv, installing `esphome` in it and going from there.
