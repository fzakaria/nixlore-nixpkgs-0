From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Thu, 01 Jan 2026 16:35:21 +0000
Message-ID: <475139.c3703881385@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3703881385
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chillcicada I didn't need those `checkFlags` to  get rid of all remaining test warnings, I suspect that is because I set the option 

```nix
  # Tests create a local http server to check update functionality
  __darwinAllowLocalNetworking = true;
```

Would you recommend disabling the tests rather than allow localNetworking in the build sandbox?
