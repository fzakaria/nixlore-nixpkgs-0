From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_26: init at 1.26.0
Date: Sat, 14 Feb 2026 18:44:48 +0000
Message-ID: <490463.c3902342782@nixpkgs.nixlore.dev>
In-Reply-To: <490463@nixpkgs.nixlore.dev>
References: <490463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490463#issuecomment-3902342782
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

worked fine on my aarch64-darwin

```
❯ ./result/bin/go version
go version go1.26.0 darwin/arm64
```

~~Do we care about the lint failure here @Mic92?~~ I guess not since the pr to master also [failed](https://github.com/NixOS/nixpkgs/actions/runs/20318719742/job/58369151036).
