From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Fri, 19 Jun 2026 16:20:03 +0000
Message-ID: <532943.c4753235231@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4753235231
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have bandwidth to take ownership of this currently.

I'd suggest someone should open a tracking issue to summarise the issue, explain migration steps, and track the affected packages; i.e. the ones that failed in https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4749045122 before `MLFLOW_ALLOW_FILE_STORE` was set.

```md
- [ ] one package 
- [ ] another package 
```

Ideally maintainers of those packages would also be pinged in the issue.

Edit: assuming the deprecated usage is in Nixpkgs; if the deprecated usage is in upstream code then we'd file issues upstream.
