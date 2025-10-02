From: "kozm9000" <kozm9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.docker.docker: init at 0.17.0
Date: Thu, 02 Oct 2025 06:25:00 +0000
Message-ID: <447852.c3359335871@nixpkgs.nixlore.dev>
In-Reply-To: <447852@nixpkgs.nixlore.dev>
References: <447852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447852#issuecomment-3359335871
X-GitHub-Login: kozm9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is it also necessary to add `passthru.updateScript = vscode-extension-update-script { };` ? I can see that only 10 extensions within nixpgks have this update script.

Or is it already applied as mentioned here https://github.com/NixOS/nixpkgs/pull/447799#discussion_r2395992960 ?
