From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.google.google-antigravity: init at 1.11.0
Date: Fri, 20 Nov 2026 21:24:30 +0000
Message-ID: <586775.c7050977396@nixpkgs.nixlore.dev>
In-Reply-To: <586775@nixpkgs.nixlore.dev>
References: <586775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586775#issuecomment-7050977396
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension downloads agy to ~/.gemini/bin at runtime, so on NixOS it won't run (not patched by autoPatchelf). see #589441
