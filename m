From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Tue, 17 Feb 2026 06:06:42 +0000
Message-ID: <485285.c3912459990@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#issuecomment-3912459990
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird Reflecting on `readOnly` and `internal` after you suggest them, I saw that `N8N_USER_FOLDER` is a `readOnly` option. It seems odd to me. Do we not want to allow someone to change the state directory if they want?
