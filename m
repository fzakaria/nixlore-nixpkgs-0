From: "skyrina" <skyrina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Thu, 23 Oct 2025 08:14:57 +0000
Message-ID: <452278.c3435676944@nixpkgs.nixlore.dev>
In-Reply-To: <452278@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#issuecomment-3435676944
X-GitHub-Login: skyrina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, it looks like setting `GDK_BACKEND=x11` fixes it, though running it in xwayland isn't ideal
