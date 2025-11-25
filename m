From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.4.4 -> 1.4.6
Date: Tue, 25 Nov 2025 01:10:40 +0000
Message-ID: <457681.c3573361523@nixpkgs.nixlore.dev>
In-Reply-To: <457681@nixpkgs.nixlore.dev>
References: <457681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457681#issuecomment-3573361523
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have to patch this?

https://github.com/flatpak/flatpak-builder/blob/main/src/builder-utils.c#L1814 `const char * argv[] = { "flatpak", "--version", NULL };`
