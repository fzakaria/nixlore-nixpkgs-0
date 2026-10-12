From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: 2.8.8 -> 3.2.0
Date: Mon, 12 Oct 2026 08:17:51 +0000
Message-ID: <570539.r5488093796@nixpkgs.nixlore.dev>
In-Reply-To: <570539@nixpkgs.nixlore.dev>
References: <570539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570539#pullrequestreview-5488093796
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this technically works, there is now an extra R package included in the extension, which needs to be in the R libs path for the extension to interact correctly with the R terminal.
