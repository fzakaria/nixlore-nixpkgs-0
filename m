From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onedpl: init at 2022.11.1
Date: Sat, 25 Apr 2026 16:11:58 +0000
Message-ID: <495872.c4320029043@nixpkgs.nixlore.dev>
In-Reply-To: <495872@nixpkgs.nixlore.dev>
References: <495872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495872#issuecomment-4320029043
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, you can work around it with adding `intel-llvm` to the `buildInputs`. That way `strictDeps = true;` works just fine

Ideally this wouldn't be required, but until I find I nice fix on the `intel-llvm` side, that should be okay for now.
