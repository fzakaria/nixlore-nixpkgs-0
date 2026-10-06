From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.4.1 -> 1.5.0
Date: Tue, 06 Oct 2026 14:34:55 +0000
Message-ID: <570102.r5430013285@nixpkgs.nixlore.dev>
In-Reply-To: <570102@nixpkgs.nixlore.dev>
References: <570102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570102#pullrequestreview-5430013285
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This release removes some config keys but nothing that is used by the NixOS module.
And hopefully https://github.com/NixOS/nixpkgs/pull/521064 we'll follow soon after this PR to validate the config, so at least the removed config keys won't fail silently.

I tested the build result on my system and saw no issues, thanks for the PR and the tests done!

Reviewed-by: zacharyarnaise <zacharyarnaise@users.noreply.github.com>
