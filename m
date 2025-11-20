From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.14 -> 1.39.15
Date: Thu, 20 Nov 2025 10:22:13 +0000
Message-ID: <463385.c3557100721@nixpkgs.nixlore.dev>
In-Reply-To: <463385@nixpkgs.nixlore.dev>
References: <463385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463385#issuecomment-3557100721
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the update from Roslyn 4 to 5 causes this.

```bash
# in omnisharp-roslyn repo:
git bisect good 0a10c6289d9c6d76af87ce6cb6327f45fdc70674
git bisect bad 1ad26485584aa3692f27603f9369a3200c04bff3
```
