From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] librewolf-bin-unwrapped: adopt, bump
Date: Wed, 31 Dec 2025 22:09:45 +0000
Message-ID: <475582.c3702962569@nixpkgs.nixlore.dev>
In-Reply-To: <475582@nixpkgs.nixlore.dev>
References: <475582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475582#issuecomment-3702962569
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR is an objective improvement security-wise.

No. You are removing `knownVulnerabilities`, while not ensuring adequate maintenance (committer is still missing). This is a regression security-wise. If security was what you cared about, the package would be dropped entirely. Relying on merge bot for security-critical things is not sufficient.

> And frankly even committers cannot commit to anything, as this is a volunteer project.

Committers remove the need to wait for merge bot, allowing immediate updates. Whether that actually happens is of course not guaranteed. But if it doesn't happen, we mark the browsers vulnerable or remove them outright. This is not an argument for keeping librewolf-bin around.
