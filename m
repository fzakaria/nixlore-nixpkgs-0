From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: enable SCIP support
Date: Wed, 08 Oct 2025 14:06:42 +0000
Message-ID: <435899.c3381720855@nixpkgs.nixlore.dev>
In-Reply-To: <435899@nixpkgs.nixlore.dev>
References: <435899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435899#issuecomment-3381720855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`scipopt-gcg` is already broken before this PR due to the cmake bump: https://hydra.nixos.org/build/309536759. Same for openroad: https://hydra.nixos.org/build/309239561/

Is it ok we deal with this in a followup PR?
