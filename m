From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipopt: cleanup
Date: Tue, 16 Dec 2025 16:16:43 +0000
Message-ID: <453929.c3661343536@nixpkgs.nixlore.dev>
In-Reply-To: <453929@nixpkgs.nixlore.dev>
References: <453929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453929#issuecomment-3661343536
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's valuable to maintain optionality for dependencies that are truly optional, even if Nixpkgs itself doesn't exercise those combinations. It preserves a lot of information about how the package itself is designed to work and how its build system works. If we drop those options, one must often resort to reading READMEs or build scripts in the source to discover what is actually optional and what is required.
