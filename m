From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-vault: 7.2.0 -> 7.7.5, switch to maintained fork
Date: Mon, 10 Nov 2025 13:50:18 +0000
Message-ID: <454705.c3511769302@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705#issuecomment-3511769302
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@numinit I think this update broke my aws-setup on macOS. 

I am getting:
```
aws-vault: error: Specified keyring backend not available, try --help
```

I was using it with macOS Keychain.

But running:
```
$ aws-vault --help
```

I don't see macOS keychain in supported backends:
```
  --backend=pass             Secret backend to use [pass file op-connect op] ($AWS_VAULT_BACKEND)
```
