From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-unwrapped: enable __structuredAttrs
Date: Sat, 02 May 2026 02:27:49 +0000
Message-ID: <515205.c4362672791@nixpkgs.nixlore.dev>
In-Reply-To: <515205@nixpkgs.nixlore.dev>
References: <515205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515205#issuecomment-4362672791
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be worth also adding `strictDeps` as well? Doesn't add anything in terms of functionality like `__structuredAttrs` does, but it might be worth adding, given the project as a whole seems to be moving towards using it by default.
