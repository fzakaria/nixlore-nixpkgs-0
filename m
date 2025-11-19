From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: init at 1.11.2-6251250307170304
Date: Wed, 19 Nov 2025 13:03:47 +0000
Message-ID: <462960.c3552588439@nixpkgs.nixlore.dev>
In-Reply-To: <462960@nixpkgs.nixlore.dev>
References: <462960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462960#issuecomment-3552588439
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sbpro86 I wasn't able to reproduce your issue. I tried:

```
nix run -f. -L antigravity-fhs
```

You can view the crash logs via `Developer: Show Logs...`; having this should help. Providing information about your system would be useful too.

To avoid spamming this PR, please create a bug report with more details: https://github.com/NixOS/nixpkgs/issues/new/choose
