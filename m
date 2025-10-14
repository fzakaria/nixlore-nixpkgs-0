From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 16:20:32 +0000
Message-ID: <451926.rc2429758790@nixpkgs.nixlore.dev>
In-Reply-To: <451926.patch.17eb6dcb27d2@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev> <451926.patch.17eb6dcb27d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#discussion_r2429758790
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/push.yml b/.github/workflows/push.yml

I was surprised to see this workflow removed without a mention in the commit message.

Dropping it makes sense, but maybe we should rephrase from "add eval to queue" -> "move eval from push to queue"?
