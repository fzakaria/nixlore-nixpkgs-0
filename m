From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh-tpm-agent: init
Date: Mon, 10 Aug 2026 17:54:43 +0000
Message-ID: <479909.rc3752023522@nixpkgs.nixlore.dev>
In-Reply-To: <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
References: <479909@nixpkgs.nixlore.dev> <479909.patch.09b7e96bfe18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479909#discussion_r3752023522
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ssh-tpm-agent.nix b/nixos/tests/ssh-tpm-agent.nix
> @@ -0,0 +1,38 @@
> +import ./make-test-python.nix (

This should probably not have this import when invoked with `runTest`

```suggestion
```

(remove the latter parens as well)
