From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 15:38:28 +0000
Message-ID: <433781.c3191879839@nixpkgs.nixlore.dev>
In-Reply-To: <433781@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#issuecomment-3191879839
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can use makeWrapper to create a bin?

JSpecify is just a JAR with a handful of (important!) annotations in it. There's no `main` routine to wrap in a binary.
