From: "rohanssrao" <rohanssrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cloudflare-warp : tunnel does not work with 2026.1.150.0
Date: Fri, 27 Mar 2026 14:41:07 +0000
Message-ID: <504119.c4143108440@nixpkgs.nixlore.dev>
In-Reply-To: <504119@nixpkgs.nixlore.dev>
References: <504119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504119#issuecomment-4143108440
X-GitHub-Login: rohanssrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting this option:

```nix
networking.firewall.checkReversePath = "loose";
```

and see if it works. I had the same problem and this fixed it for me.
