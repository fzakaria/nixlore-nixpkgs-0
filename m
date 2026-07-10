From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockets: use pytestCheckHook to actually disable tests
Date: Fri, 10 Jul 2026 13:32:54 +0000
Message-ID: <540345.c4935866020@nixpkgs.nixlore.dev>
In-Reply-To: <540345@nixpkgs.nixlore.dev>
References: <540345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540345#issuecomment-4935866020
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with pytest i now see a difference between `python312Packages` and `python313Packages` since `"test_writing_in_send_context_fails"` is deselected correctly now:
```
collected 1959 items / 20 deselected / 1939 selected
```

```
collected 1959 items / 16 deselected / 1943 selected
```
