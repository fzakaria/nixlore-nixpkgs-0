From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.61.1 -> 0.65.1
Date: Mon, 29 Jun 2026 14:45:20 +0000
Message-ID: <534847.c4833832342@nixpkgs.nixlore.dev>
In-Reply-To: <534847@nixpkgs.nixlore.dev>
References: <534847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534847#issuecomment-4833832342
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to exclude one more test case to get this working on `aarch64-darwin`:

```
open_url_runtime::tests::test_open_url_helper_ipc_succeeds_when_supervisor_approves
```

Otherwise it chokes because the socket path is too long.
