From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mklittlefs: init at 4.1.0
Date: Fri, 28 Nov 2025 09:56:57 +0000
Message-ID: <450086.c3588625581@nixpkgs.nixlore.dev>
In-Reply-To: <450086@nixpkgs.nixlore.dev>
References: <450086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450086#issuecomment-3588625581
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because `-Werror`. You can add `-Wno-error=vla-cxx-extension`
