From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspeedrun: init at 0.3.3
Date: Tue, 30 Sep 2025 18:25:48 +0000
Message-ID: <447503.c3353327934@nixpkgs.nixlore.dev>
In-Reply-To: <447503@nixpkgs.nixlore.dev>
References: <447503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447503#issuecomment-3353327934
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rather than the patchelf block, could you try using `autoPatchelfHook` and `runtimeDependencies`?

Kicking myself for forgetting `authPatchelfHook` exists. Thanks!
