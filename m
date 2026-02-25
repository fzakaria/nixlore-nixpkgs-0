From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: extend PATH with config instead of overriding
Date: Wed, 25 Feb 2026 01:59:25 +0000
Message-ID: <491409.c3956231376@nixpkgs.nixlore.dev>
In-Reply-To: <491409@nixpkgs.nixlore.dev>
References: <491409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491409#issuecomment-3956231376
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur doesn't this issue imply that things are going to break when we remove the patch that causes generators to get the manager's environment? Isn't that patch the only reason this PR fixes the issue correctly?
