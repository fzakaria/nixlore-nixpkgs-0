From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Wed, 31 Dec 2025 17:59:39 +0000
Message-ID: <452012.c3702612483@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-3702612483
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the purpose is to reduce runtime closure size due to unecessary deps between two use-cases of a package, the idiomatic solution is to stuff them in separate outputs like `bin` and `lib`.
