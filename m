From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Wed, 01 Oct 2025 12:16:14 +0000
Message-ID: <447265.c3356040993@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3356040993
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok at least we found the reason. Should we set `__noChroot = stdenv.isDarwin` or disable the version check on darwin like you did?
