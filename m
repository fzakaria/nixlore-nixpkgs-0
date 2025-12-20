From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: remove the unexpected key bindings
Date: Sat, 20 Dec 2025 01:28:24 +0000
Message-ID: <467061.c3677182939@nixpkgs.nixlore.dev>
In-Reply-To: <467061@nixpkgs.nixlore.dev>
References: <467061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467061#issuecomment-3677182939
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableZshIntegration` is not activated by these completion scripts so this should not break your config. I'm not sure if you've actually enabled the corresponding option, or if you're still relying on adding the package directly to your local packages.
