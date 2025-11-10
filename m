From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anytype: fails to load interface
Date: Mon, 10 Nov 2025 20:55:35 +0000
Message-ID: <460280.c3513860140@nixpkgs.nixlore.dev>
In-Reply-To: <460280@nixpkgs.nixlore.dev>
References: <460280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460280#issuecomment-3513860140
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this seems to be caused by Electron being upgraded from 37 to 38. I've submitted a fix in #460471. In the meantime, you can use anytype from 25.05. Using the stable channel is generally a good idea for crucial software you depend on, as unstable can, well, break.
