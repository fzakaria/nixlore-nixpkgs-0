From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: gcc
Date: Wed, 20 Aug 2025 06:47:11 +0000
Message-ID: <435070.c3204417027@nixpkgs.nixlore.dev>
In-Reply-To: <435070@nixpkgs.nixlore.dev>
References: <435070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435070#issuecomment-3204417027
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am good with either option, I just think it should be available somehow, because clang can be a hassle on Linux on some scenarios. (Like having to mix clangStdenv and stdEnv in a single project).

You can mix the two with no issues. It is only `libcxxStdenv` that is tricky.
