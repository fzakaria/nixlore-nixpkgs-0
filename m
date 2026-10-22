From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Thu, 22 Oct 2026 05:21:58 +0000
Message-ID: <576213.c6333398472@nixpkgs.nixlore.dev>
In-Reply-To: <576213@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#issuecomment-6333398472
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` on `aarch64-darwin`:

```
2 packages built:
goldfish tbox
```

No build failures. The `tbox` change only affects Darwin, and it currently has no other in-tree dependents. Linux coverage is provided by ofborg.
