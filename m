From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Handle only y and m in readConfig, plus one minor fix
Date: Fri, 19 Sep 2025 16:48:15 +0000
Message-ID: <444250.c3312931768@nixpkgs.nixlore.dev>
In-Reply-To: <444250@nixpkgs.nixlore.dev>
References: <444250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444250#issuecomment-3312931768
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes here work for me, however I think it would be nicer to have `getValue` do something meaningful for string values, currently they always return `null`.
