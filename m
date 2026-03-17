From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: init at 1.1.1
Date: Tue, 17 Mar 2026 02:07:20 +0000
Message-ID: <500481.c4071843120@nixpkgs.nixlore.dev>
In-Reply-To: <500481@nixpkgs.nixlore.dev>
References: <500481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500481#issuecomment-4071843120
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I asked in https://github.com/NixOS/nixpkgs/pull/466763#discussion_r2942175664, how about using `useDefault` for that case? I'm extending the default config to add a tailscale-key.

```toml
[extend]
useDefault = true
```

https://github.com/gitleaks/gitleaks/blob/8d1f98c7967eb1e79cb44ac6241a124e145d2165/README.md?plain=1#L288-L293
