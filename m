From: "p-h" <p-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 13:17:51 +0000
Message-ID: <532737.c4742316968@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-4742316968
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also this might break users relying on this to retreive the python provider (which can be useful).

This is only for the cases where the e.g. the python provider is disabled by passing withPython3=false
