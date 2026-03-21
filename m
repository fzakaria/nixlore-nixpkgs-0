From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/initrd: refactor `secrets` option into `secretPaths` and `extraSecretsHook`
Date: Sat, 21 Mar 2026 18:57:25 +0000
Message-ID: <493445.c4103980473@nixpkgs.nixlore.dev>
In-Reply-To: <493445@nixpkgs.nixlore.dev>
References: <493445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493445#issuecomment-4103980473
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aij Yes, that's what my PR (https://github.com/NixOS/nixpkgs/pull/501701) would have fixed. Though you could work around it by doing the `toString` manually and replacing `/root/secrets/initrd/ssh_host_ed25519_key` with `"/root/secrets/initrd/ssh_host_ed25519_key"` (which is arguably what you should be doing anyway, see my comment in that PR)
