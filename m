From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uv: 0.9.9 -> 0.9.12
Date: Tue, 25 Nov 2025 20:49:35 +0000
Message-ID: <465050.c3577536918@nixpkgs.nixlore.dev>
In-Reply-To: <465050@nixpkgs.nixlore.dev>
References: <465050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465050#issuecomment-3577536918
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The majority of which are `home-assistant-component-tests`
```console
[nix-shell:~/coding/nixpkgs]$ cat ~/Downloads/x86_64-linux/diff.json | jq .rebuilds | grep -cP '"home-assistant-component-tests.*"'
1019
```
