From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Tue, 30 Dec 2025 17:04:26 +0000
Message-ID: <475139.c3699963679@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3699963679
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like reusing the fetchLibrustyV8 from deno, as it means we get updates from them, rather than having to maintain that version via an update script.


As it’s mentioned in deno, it’s not recommended to use the fetchLibrustyV8 for external packages. Maintaining it separately is a more  common way.
