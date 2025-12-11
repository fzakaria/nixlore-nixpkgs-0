From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: Split moreutils into separate packages
Date: Thu, 11 Dec 2025 22:30:34 +0000
Message-ID: <469882.c3644066062@nixpkgs.nixlore.dev>
In-Reply-To: <469882@nixpkgs.nixlore.dev>
References: <469882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469882#issuecomment-3644066062
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @k0ral @pSub What do you think?

Since you asked: I don’t have a strong opinion on splitting `moreutils`. I don’t feel it’s necessary, but I’m not opposed to it either, so long as we keep a `moreutils` metapackage that installs the full bundle (using `buildEnv`, I guess ?), and it doesn’t add too much boilerplate to maintain.
