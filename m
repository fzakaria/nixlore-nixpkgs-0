From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] canboat: init at 6.2.2
Date: Mon, 29 Jun 2026 01:47:29 +0000
Message-ID: <535847.c4828279242@nixpkgs.nixlore.dev>
In-Reply-To: <535847@nixpkgs.nixlore.dev>
References: <535847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535847#issuecomment-4828279242
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 Applied in the latest push:

 - Replaced the manual install -Dm755 with installBin from installShellFiles (added to nativeBuildInputs).
 - Switched rev to tag = "v${finalAttrs.version}", which is the more common convention.

Still builds fine on x86_64-linux and aarch64-linux.

Thanks @ethancedwards8 for their advice which helped me improve this package! #535848
