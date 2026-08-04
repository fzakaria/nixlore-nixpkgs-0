From: "DenzoNL" <DenzoNL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 04 Aug 2026 21:59:30 +0000
Message-ID: <547607.c5185099327@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5185099327
X-GitHub-Login: DenzoNL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj I found one more small thing that's broken: ROM patching results in the following error:

```
23:57:08ERROR[patch]Unexpected patching error: [Errno 2] No such file or directory: 'node'
```

Would it be okay to let that slide and fix in a separate MR, so that this one doesn't keep getting delayed further?

Probably a simple fix similar to RAHasher though where we just need to add node to the executable path though
